const { Pool } = require('pg')
const pool = new Pool({
    host: 'db',
    port: 5432,
    user: 'cateuser',
    password: 'catepass',
    database: 'catering'
})

module.exports = pool