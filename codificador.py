import tkinter
import tkinter.messagebox
import tkinter.ttk

ventana = tkinter.Tk()
ventana.title("Codificador")
ventana.geometry("500x600")    

descripcion = tkinter.Label(ventana, text= 'Ingresa los valores correspondientes: ')
descripcion.place(x=50,y=20)

tipoOp = ['Type R']
combo1  = tkinter.ttk.Combobox(ventana, values= tipoOp)
combo1.set('Selecciona opcion')
combo1.place(x=140,y=60)
op1 = tkinter.Label(ventana, text='opcode =')
op1.place(x=50,y=60)

op2 = tkinter.Label(ventana, text='RS = $')
op2.place(x=50,y=100)
ent1 = tkinter.Entry(ventana)
ent1.place(x=140,y=100)

op3 = tkinter.Label(ventana, text='RT = $')
op3.place(x=50,y=140)
ent2 = tkinter.Entry(ventana)
ent2.place(x=140,y=140)

op4 = tkinter.Label(ventana, text='RD = $')
op4.place(x=50,y=180)
ent3 = tkinter.Entry(ventana)
ent3.place(x=140,y=180)

op5 = tkinter.Label(ventana, text='shamt = $')
op5.place(x=50,y=220)
ent4 = tkinter.Entry(ventana)
ent4.place(x=140,y=220)
ent4.insert(0, "$000000")
ent4.configure(state='disable')


op6 = tkinter.Label(ventana, text='funct = ')
op6.place(x=50,y=260)
tipoFunct = ['Add','Sub','Mul','Div','Or','And','SLT','NOP']
combo2  = tkinter.ttk.Combobox(ventana, values= tipoFunct)
combo2.set('Selecciona opcion')
combo2.place(x=140,y=260)

cod = tkinter.Button(ventana, text='Codificar',command=lambda:(codificar()))
cod.place(x=50,y=300)

#traduccion = ''
trdcLbl = tkinter.Label(ventana, text='Traduccion:')
trdcLbl.place(x=50,y=340)
trdcEnt = tkinter.Entry(ventana, width=50)
trdcEnt.place(x=140,y=340)

bitLbl1 = tkinter.Label(ventana, text='Dir. #1')
bitLbl1.place(x=50,y=380)
bitEnt1 = tkinter.Entry(ventana)
bitEnt1.place(x=140,y=380)

bitLbl2 = tkinter.Label(ventana, text='Dir. #2')
bitLbl2.place(x=50,y=420)
bitEnt2 = tkinter.Entry(ventana)
bitEnt2.place(x=140,y=420)

bitLbl3 = tkinter.Label(ventana, text='Dir. #3')
bitLbl3.place(x=50,y=460)
bitEnt3 = tkinter.Entry(ventana)
bitEnt3.place(x=140,y=460)

bitLbl4 = tkinter.Label(ventana, text='Dir. #4')
bitLbl4.place(x=50,y=500)
bitEnt4 = tkinter.Entry(ventana)
bitEnt4.place(x=140,y=500)



def codificar():
    if(combo1.get() != 'Selecciona opcion'):
        dicType = {'Type R': '000000'}
        tipoInst = dicType[combo1.get()]
        #print(tipoInst)
    else:
        tkinter.messagebox.showinfo("Alerta", 'Selecciona un tipo de instruccion.')

    def decToBin(num,bits):
        num = bin(num)[2:]
        result = str(num.zfill(bits))

        return result
    
    rs = decToBin(int(ent1.get()),5)

    rt = decToBin(int(ent2.get()),5)

    rd = decToBin(int(ent3.get()),5)

    if(combo2.get() != 'Selecciona opcion'):
        dicFunct = {
            'Add': '100000', #['Add','Sub','Mul','Div','Or','And','SLT','Nop']
            'Sub': '100010',
            'Mul': '011000',
            'Div': '011010',
            'Or': '100101',
            'And': '100100',
            'SLT': '101010',
            'NOP': '000000'
            }
        funct = dicFunct[combo2.get()]
    else:
        tkinter.messagebox.showinfo("Alerta", 'Selecciona una funcion.')

    traduccion = tipoInst + rs + rt + rd +'00000' + funct
    trdcFinal = tipoInst + '_' + rs + '_' + rt + '_' + rd + '_' + '00000' + '_' + funct
    #print(traduccion)
    bitEnt1.insert(0, traduccion[0:8])
    bitEnt2.insert(0, traduccion[8:16])
    bitEnt3.insert(0, traduccion[16:24])
    bitEnt4.insert(0, traduccion[24:32])

    trdcEnt.insert(0,trdcFinal)

def reiniciar():
    ent1.delete(0,tkinter.END)
    ent2.delete(0,tkinter.END)
    ent3.delete(0,tkinter.END)
    trdcEnt.delete(0,tkinter.END)
    bitEnt1.delete(0,tkinter.END)
    bitEnt2.delete(0,tkinter.END)
    bitEnt3.delete(0,tkinter.END)
    bitEnt4.delete(0,tkinter.END)

rstrt = tkinter.Button(ventana, text='Reiniciar',command=lambda:(reiniciar()))
rstrt.place(x=200,y=300)

def salir():
    ventana.destroy()

ventana.mainloop()