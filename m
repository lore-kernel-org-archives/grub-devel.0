Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FdFW5-000753-6f
	for mharc-grub-devel@gnu.org; Mon, 08 May 2006 19:51:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FdFW3-000742-27
	for grub-devel@gnu.org; Mon, 08 May 2006 19:51:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FdFVy-00071q-7z
	for grub-devel@gnu.org; Mon, 08 May 2006 19:51:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FdFVy-00071g-15
	for grub-devel@gnu.org; Mon, 08 May 2006 19:51:46 -0400
Received: from [212.27.42.35] (helo=smtp5-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FdFWt-0004jh-10
	for grub-devel@gnu.org; Mon, 08 May 2006 19:52:44 -0400
Received: from yoda (std93-4-82-229-216-106.fbx.proxad.net [82.229.216.106])
	by smtp5-g19.free.fr (Postfix) with ESMTP id BC05024C57
	for <grub-devel@gnu.org>; Tue,  9 May 2006 01:51:41 +0200 (CEST)
From: =?iso-8859-1?Q?Eric_Salom=E9?= <esalome@ctx.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Tue, 9 May 2006 01:51:41 +0200
Message-ID: <003001c672fa$5adab170$0b00a8c0@yoda>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0031_01C6730B.1E668EB0"
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.2627
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.2869
In-Reply-To: <3C2082E50F32E1459503A8E675E24EE4B0462A@icex3.ic.ac.uk>
Importance: Normal
Subject: RE : a simple list
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 08 May 2006 23:51:51 -0000

This is a multi-part message in MIME format.

------=_NextPart_000_0031_01C6730B.1E668EB0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi,

I didn=92t take a good look at current iterate functions in Grub 2, yet.

=20

Most iterations needs a =93init=94 (before treatment of first item) and =
a
=93fini=94 (after treatment of last item).

Further more, one might want to make iteration functions =
=93re-entrant=94
(or recursive), or call-back other functions in a generic way.

=20

One way to get to such behavior easily cost a bit more than the example
you provided :=20

you may just add an argument (let=92s call it the context object) to the
call of the iterate function :

=20

#define grub_iterate_list(list, func, context) \
  {typeof(list) el =3D list; while (el) {func(context, el); =
el=3Del->next;}
func(context, NULL)}
or

#define grub_iterate_list(list, func) \
  {void * context =3D NULL; typeof(list) el =3D list; while (el)
{func(&context, el); el=3Del->next;} func(&context, NULL)}
but I prefer the first define as it allows transmission of a full
context to the iteration function.

=20

my_struct * my_ctxt;

=20

my_ctxt =3D NULL; grub_iterate_list(list, my_func, &my_ctxt);

=20

void my_func (my_struct ** ctxt, my_item * item) {

      if (item =3D=3D NULL) {

          /* End of iteration : Do any cleanup */

          if (*ctxt =3D=3D NULL) return;

          free (*ctxt) =85=85

          =85..

          return;

      }

      if (*ctxt =3D=3D NULL) {

           /* First iteration : Do any initialization */

           *ctxt =3D malloc (sizeof (my_struct)); =85.

           =85..

}

/* Do the iteration stuff */

=85..

return;

}

=20

In grub_iterate_list_brk, you can use context to send a patern or model
object to compare each item of the list with.

=20

The draw back is it makes iteration function a bit less readable, but a
lot more powerful.

                       =20

_________________________________________

Eric Salom=E9 =96 Paris, France

=20

-----Message d'origine-----
De : grub-devel-bounces+esalome=3Dctx.net@gnu.org
[mailto:grub-devel-bounces+esalome=3Dctx.net@gnu.org] De la part de
Guffens, Vincent
Envoy=E9 : lundi 8 mai 2006 01:14
=C0 : grub-devel@gnu.org
Objet : a simple list

=20

Hi,

I need to use a simple list to register the pci devices, drivers and so
on. I notice that there are lists like that already in the code so what
would you think about having a list.h file like that ?

/* A very simple list.
 *
 * If you want a list of struct myitem
 * you do
 *
 * struct myitem *item_list;
 *
 * where myitem MUST have its next pointer as the FIRST field
 *
 * and you can then add, delete the EL item,
 * grub_add_list (&item_list, el);
 * grub_del_list (&item_list, el);
 *
 * or call HOOK(item) for each element of the list
 * grub_iterate_list (item_list, hook);
 *
 * This brk version will point el to the list item for which
 * HOOK(EL) returns a non-null value
 * grub_iterate_list_brk (item_list, hook, el);
 *
 */

struct obj {
  struct obj *next; /* MUST BE FIRST */
};

#define grub_del_list(list, el) _grub_del_list((struct obj**) list,
(struct obj*) el)
#define grub_add_list(list, el) _grub_add_list((struct obj**) list,
(struct obj*) el)
#define grub_find_list(list, el) \
  (typeof(list)) _grub_find_list((struct obj*) list, (struct obj*) el)
#define grub_iterate_list(list, func) \
  {typeof(list) el =3D list; while (el) {func(el); el=3Del->next;}}
#define grub_iterate_list_brk(list, func, it) \
  {typeof(list) el =3D list; it =3D 0; \
    while (el) {if (func(el)) {it =3D el; break;} el=3Del->next; }}

static inline struct obj*  _grub_find_list (struct obj *list, struct obj
*el)
{
  struct obj *it =3D list;
  for (it =3D list; it; it=3Dit->next)
  {
    if (it =3D=3D el) return el;
  }
  return 0;
};

static inline void _grub_add_list (struct obj **list, struct obj *el)
{
  if ( (!el) || (_grub_find_list (*list, el)) )
    return;
=20
  el->next =3D *list;
  *list =3D el;
};

static inline void _grub_del_list (struct obj **list, struct obj *el)
{
  struct obj **p;
  struct obj *q;

  for (p =3D list, q =3D *p; q; p =3D &(q->next), q =3D q->next)
    if (q =3D=3D el)
      {
        *p =3D q->next;
        break;
      }
};


------=_NextPart_000_0031_01C6730B.1E668EB0
Content-Type: text/html;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2//EN">
<html>

<head>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; =
charset=3Diso-8859-1">


<meta name=3DGenerator content=3D"Microsoft Word 10 (filtered)">
<title>a simple list</title>

<style>
<!--
 /* Font Definitions */
 @font-face
	{font-family:Tahoma;
	panose-1:2 11 6 4 3 5 4 4 2 4;}
 /* Style Definitions */
 p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0cm;
	margin-bottom:.0001pt;
	font-size:12.0pt;
	font-family:"Times New Roman";}
a:link, span.MsoHyperlink
	{color:blue;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{color:purple;
	text-decoration:underline;}
p
	{margin-right:0cm;
	margin-left:0cm;
	font-size:12.0pt;
	font-family:"Times New Roman";}
span.StyleCourrierlectronique18
	{color:black;}
@page Section1
	{size:595.3pt 841.9pt;
	margin:70.85pt 70.85pt 70.85pt 70.85pt;}
div.Section1
	{page:Section1;}
-->
</style>

</head>

<body lang=3DFR link=3Dblue vlink=3Dpurple>

<div class=3DSection1>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB style=3D'font-size:12.0pt;color:black'><!-- Converted from =
text/plain format -->Hi,</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB style=3D'font-size:12.0pt;color:black'>I didn&#8217;t take =
a good look
at current iterate functions in Grub 2, yet.</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB =
style=3D'font-size:12.0pt;color:black'>&nbsp;</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB style=3D'font-size:12.0pt;color:black'>Most iterations =
needs a &#8220;init&#8221;
(before treatment of first item) and a &#8220;fini&#8221; (after =
treatment of
last item).</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB style=3D'font-size:12.0pt;color:black'>Further more, one =
might want to
make iteration functions &#8220;re-entrant&#8221; (or recursive), or =
call-back
other functions in a generic way.</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB =
style=3D'font-size:12.0pt;color:black'>&nbsp;</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB style=3D'font-size:12.0pt;color:black'>One way to get to =
such behavior
easily cost a bit more than the example you provided : =
</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB style=3D'font-size:12.0pt;color:black'>you may just add an =
argument
(let&#8217;s call it the context object) to the call of the iterate =
function :</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB =
style=3D'font-size:12.0pt;color:black'>&nbsp;</span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Times New Roman"><span =
lang=3DEN-GB
style=3D'font-size:10.0pt'>#define grub_iterate_list(list, func, =
context) \<br>
&nbsp; {typeof(list) el =3D list; while (el) {func(context, el); =
el=3Del-&gt;next;}
func(context, NULL)}<br>
or</span></font></p>

<p class=3DMsoNormal><font size=3D2 face=3D"Times New Roman"><span =
lang=3DEN-GB
style=3D'font-size:10.0pt'>#define grub_iterate_list(list, func) \<br>
&nbsp; {void * context =3D NULL; typeof(list) el =3D list; while (el) =
{func(&amp;context,
el); el=3Del-&gt;next;} func(&amp;context, NULL)}<br>
but I prefer the first define as it allows transmission of a full =
context to
the iteration function.</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB =
style=3D'font-size:12.0pt;color:black'>&nbsp;</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>my_struct
* my_ctxt;</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>&nbsp;</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>my_ctxt
=3D NULL; grub_iterate_list(list, my_func, =
&amp;my_ctxt);</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>&nbsp;</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>void my_func
(my_struct ** ctxt, my_item * item) {</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>=A0=A0=A0=A0=A0 if
(item =3D=3D NULL) {</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>=A0=A0=A0=A0=A0 =A0=A0=A0
/* End of iteration : Do any cleanup */</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>=A0=A0=A0=A0=A0 =A0=A0=A0
if (*ctxt =3D=3D NULL) return;</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>=A0=A0=A0=A0=A0 =A0=A0=A0
free (*ctxt) &#8230;&#8230;</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>=A0=A0=A0=A0=A0 =A0=A0=A0
&#8230;..</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>=A0=A0=A0=A0=A0 =A0=A0=A0
return;</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>=A0=A0=A0=A0=A0 }</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>=A0=A0=A0=A0=A0 if
(*ctxt =3D=3D NULL) {</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>=A0=A0=A0=A0=A0 =A0=A0=A0=A0
/* First iteration : Do any initialization */</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>=A0=A0=A0=A0=A0 =A0=A0=A0=A0
*ctxt =3D malloc (sizeof (my_struct)); &#8230;.</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>=A0=A0=A0=A0=A0 =A0=A0=A0=A0
&#8230;..</span></font></p>

<p class=3DMsoNormal style=3D'text-indent:35.4pt'><font size=3D2 =
color=3Dblack
face=3D"Courier New"><span lang=3DEN-GB =
style=3D'font-size:10.0pt;font-family:"Courier New";
color:black'>}</span></font></p>

<p class=3DMsoNormal style=3D'text-indent:35.4pt'><font size=3D2 =
color=3Dblack
face=3D"Courier New"><span lang=3DEN-GB =
style=3D'font-size:10.0pt;font-family:"Courier New";
color:black'>/* Do the iteration stuff */</span></font></p>

<p class=3DMsoNormal style=3D'text-indent:35.4pt'><font size=3D2 =
color=3Dblack
face=3D"Courier New"><span lang=3DEN-GB =
style=3D'font-size:10.0pt;font-family:"Courier New";
color:black'>&#8230;..</span></font></p>

<p class=3DMsoNormal style=3D'text-indent:35.4pt'><font size=3D2 =
color=3Dblack
face=3D"Courier New"><span lang=3DEN-GB =
style=3D'font-size:10.0pt;font-family:"Courier New";
color:black'>return;</span></font></p>

<p class=3DMsoNormal><font size=3D2 color=3Dblack face=3D"Courier =
New"><span
lang=3DEN-GB style=3D'font-size:10.0pt;font-family:"Courier =
New";color:black'>}</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB =
style=3D'font-size:12.0pt;color:black'>&nbsp;</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB style=3D'font-size:12.0pt;color:black'>In =
grub_iterate_list_brk, you
can use context to send a patern or model object to compare each item of =
the
list with.</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB =
style=3D'font-size:12.0pt;color:black'>&nbsp;</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB style=3D'font-size:12.0pt;color:black'>The draw back is it =
makes
iteration function a bit less readable, but a lot more =
powerful.</span></font></p>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB =
style=3D'font-size:12.0pt;color:black'>=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 </span></font></p>

<div>

<p class=3DMsoNormal><font size=3D1 color=3Dblack face=3DArial><span =
lang=3DEN-GB
style=3D'font-size:8.0pt;font-family:Arial;color:black'>_________________=
________________________</span></font></p>

<p class=3DMsoNormal><font size=3D1 color=3Dblack face=3DArial><span =
lang=3DEN-GB
style=3D'font-size:8.0pt;font-family:Arial;color:black'>Eric Salom=E9 =
</span></font><font
size=3D2 color=3Dblack face=3DArial><span lang=3DEN-GB =
style=3D'font-size:10.0pt;
font-family:Arial;color:black'>&#8211; </span></font><font size=3D1 =
color=3Dblack
face=3DArial><span lang=3DEN-GB =
style=3D'font-size:8.0pt;font-family:Arial;
color:black'>Paris, France</span></font></p>

</div>

<p class=3DMsoNormal><font size=3D3 color=3Dblack face=3D"Times New =
Roman"><span
lang=3DEN-GB =
style=3D'font-size:12.0pt;color:black'>&nbsp;</span></font></p>

<div style=3D'border:none;border-left:solid blue 1.5pt;padding:0cm 0cm =
0cm 4.0pt'>

<p class=3DMsoNormal><font size=3D2 face=3DTahoma><span =
style=3D'font-size:10.0pt;
font-family:Tahoma'>-----Message d'origine-----<br>
<b><span style=3D'font-weight:bold'>De&nbsp;:</span></b>
grub-devel-bounces+esalome=3Dctx.net@gnu.org
[mailto:grub-devel-bounces+esalome=3Dctx.net@gnu.org] <b><span =
style=3D'font-weight:
bold'>De la part de</span></b> Guffens, Vincent<br>
<b><span style=3D'font-weight:bold'>Envoy=E9&nbsp;:</span></b> lundi 8 =
mai 2006
01:14<br>
<b><span style=3D'font-weight:bold'>=C0&nbsp;:</span></b> =
grub-devel@gnu.org<br>
<b><span style=3D'font-weight:bold'>Objet&nbsp;:</span></b> a simple =
list</span></font></p>

<p class=3DMsoNormal><font size=3D3 face=3D"Times New Roman"><span =
style=3D'font-size:
12.0pt'>&nbsp;</span></font></p>

<p><font size=3D2 face=3D"Times New Roman"><span =
style=3D'font-size:10.0pt'>Hi,<br>
<br>
I need to use a simple list to register the pci devices, drivers and so =
on. I
notice that there are lists like that already in the code so what would =
you
think about having a list.h file like that ?<br>
<br>
/* A very simple list.<br>
&nbsp;*<br>
&nbsp;* If you want a list of struct myitem<br>
&nbsp;* you do<br>
&nbsp;*<br>
&nbsp;* struct myitem *item_list;<br>
&nbsp;*<br>
&nbsp;* where myitem MUST have its next pointer as the FIRST field<br>
&nbsp;*<br>
&nbsp;* and you can then add, delete the EL item,<br>
&nbsp;* grub_add_list (&amp;item_list, el);<br>
&nbsp;* grub_del_list (&amp;item_list, el);<br>
&nbsp;*<br>
&nbsp;* or call HOOK(item) for each element of the list<br>
&nbsp;* grub_iterate_list (item_list, hook);<br>
&nbsp;*<br>
&nbsp;* This brk version will point el to the list item for which<br>
&nbsp;* HOOK(EL) returns a non-null value<br>
&nbsp;* grub_iterate_list_brk (item_list, hook, el);<br>
&nbsp;*<br>
&nbsp;*/<br>
<br>
struct obj {<br>
&nbsp; struct obj *next; /* MUST BE FIRST */<br>
};<br>
<br>
#define grub_del_list(list, el) _grub_del_list((struct obj**) list, =
(struct
obj*) el)<br>
#define grub_add_list(list, el) _grub_add_list((struct obj**) list, =
(struct
obj*) el)<br>
#define grub_find_list(list, el) \<br>
&nbsp; (typeof(list)) _grub_find_list((struct obj*) list, (struct obj*) =
el)<br>
#define grub_iterate_list(list, func) \<br>
&nbsp; {typeof(list) el =3D list; while (el) {func(el); =
el=3Del-&gt;next;}}<br>
#define grub_iterate_list_brk(list, func, it) \<br>
&nbsp; {typeof(list) el =3D list; it =3D 0; \<br>
&nbsp;&nbsp;&nbsp; while (el) {if (func(el)) {it =3D el; break;} =
el=3Del-&gt;next;
}}<br>
<br>
static inline struct obj*&nbsp; _grub_find_list (struct obj *list, =
struct obj
*el)<br>
{<br>
&nbsp; struct obj *it =3D list;<br>
&nbsp; for (it =3D list; it; it=3Dit-&gt;next)<br>
&nbsp; {<br>
&nbsp;&nbsp;&nbsp; if (it =3D=3D el) return el;<br>
&nbsp; }<br>
&nbsp; return 0;<br>
};<br>
<br>
static inline void _grub_add_list (struct obj **list, struct obj =
*el)<br>
{<br>
&nbsp; if ( (!el) || (_grub_find_list (*list, el)) )<br>
&nbsp;&nbsp;&nbsp; return;<br>
&nbsp;<br>
&nbsp; el-&gt;next =3D *list;<br>
&nbsp; *list =3D el;<br>
};<br>
<br>
static inline void _grub_del_list (struct obj **list, struct obj =
*el)<br>
{<br>
&nbsp; struct obj **p;<br>
&nbsp; struct obj *q;<br>
<br>
&nbsp; for (p =3D list, q =3D *p; q; p =3D &amp;(q-&gt;next), q =3D =
q-&gt;next)<br>
&nbsp;&nbsp;&nbsp; if (q =3D=3D el)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *p =3D q-&gt;next;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; break;<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
};</span></font></p>

</div>

</div>

</body>

</html>

------=_NextPart_000_0031_01C6730B.1E668EB0--



