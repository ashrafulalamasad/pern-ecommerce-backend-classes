const express = require('express')
const cors = require('cors')
const fs = require('fs/promises')
const dataPath = './data.json'
const app = express()
app.use(cors())
app.use(express.json())

app.listen(3000, () => {
  console.log(`App listening on port 3000`)
})

async function readData(){
  try{
    const data = await fs.readFile(dataPath, 'utf8')
    return JSON.parse(data || '[]')
  }catch(err){
    if(err.code === 'ENOENT'){
      return []
    }
    console.error(err)
    throw err
  }
}

async function writeData(data){
  try{
    await fs.writeFile(dataPath, JSON.stringify(data, null, 2), 'utf8')
  }catch(err){
    console.error(err)
    throw err
  }
}

// To get all users

app.get('/users', async (req, res)=>{
  try{
    const users = await readData()
    res.json(users)
  }catch(err){
    res.status(500).send('Internal Server Error')
  }
});

// To get a user by ID

app.get('/users/:id', async (req, res)=>{
  try{
    const users = await readData()
    const user = users.find(u => u.id === parseInt(req.params.id))
    if(!user){
      res.status(404).send('User not found')
    }else{
      res.json(user)
    }
  }catch(err){
    res.status(500).send('Internal Server Error')
  }
})

// To create a new user

app.post('/users', async (req, res) => {
  try{
    const users = await readData();
    const maxId = users.length > 0 ? Math.max(...users.map(u => u.id)) : 0;
    const newId = maxId + 1;
    const { name, job, country } = req.body;
    const newUser = { id: newId, name, job, country };
    users.push(newUser);
    await writeData(users);
    res.status(201).json(newUser);
  }catch(err){
    res.status(500).send('Internal Server Error');
  }
});

app.put('/users/:id', async (req, res) => {
  try{
    const users = await readData();
    const userIndex = users.findIndex(u => u.id === parseInt(req.params.id));
    if (userIndex === -1) {
      return res.status(404).send('User not found');
    }
    const updatedUser = { id: parseInt(req.params.id), ...req.body };
    users[userIndex] = updatedUser;
    await writeData(users);
    res.json(updatedUser);
  }catch(err){
    res.status(500).send('Internal Server Error');
  }
});

// To update a user's data partially

app.patch('/users/:id', async (req, res) => {
  try{
    const users = await readData();
    const userIndex = users.findIndex(u => u.id === parseInt(req.params.id));
    if (userIndex === -1) {
      return res.status(404).send('User not found');
    }
    Object.assign(users[userIndex], req.body);
    await writeData(users);
    res.json(users[userIndex]);
  }catch(err){
    res.status(500).send('Internal Server Error');
  }
});

// To delete a user

app.delete('/users/:id', async (req, res) => {
  try{
    const users = await readData(); 
    const userIndex = users.findIndex(u => u.id === parseInt(req.params.id));
    if (userIndex === -1) {
      return res.status(404).send('User not found');
    }
    users.splice(userIndex, 1); 
    await writeData(users);
    res.status(204).send();
  }catch(err){
    res.status(500).send('Internal Server Error');
  }
});


