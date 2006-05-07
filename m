Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FcsSG-0000uX-FR
	for mharc-grub-devel@gnu.org; Sun, 07 May 2006 19:14:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FcsSF-0000uR-2u
	for grub-devel@gnu.org; Sun, 07 May 2006 19:14:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FcsSD-0000uF-Jr
	for grub-devel@gnu.org; Sun, 07 May 2006 19:14:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FcsSD-0000uB-Dy
	for grub-devel@gnu.org; Sun, 07 May 2006 19:14:21 -0400
Received: from [155.198.5.113] (helo=mr3.cc.ic.ac.uk)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FcsSv-0002BN-4G
	for grub-devel@gnu.org; Sun, 07 May 2006 19:15:05 -0400
Received: from icexp4.cc.ic.ac.uk ([155.198.3.44] helo=icex.imperial.ac.uk)
	by mr3.cc.ic.ac.uk with smtp (Exim 4.51) id 1FcsSB-0006v5-Nt
	for grub-devel@gnu.org; Mon, 08 May 2006 00:14:19 +0100
Received: from icex3.ic.ac.uk ([155.198.3.3]) by icex.imperial.ac.uk with
	Microsoft SMTPSVC(6.0.3790.1830); Mon, 8 May 2006 00:14:19 +0100
X-MimeOLE: Produced By Microsoft Exchange V6.5.7226.0
Content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----_=_NextPart_001_01C6722B.F77884C3"
Date: Mon, 8 May 2006 00:14:18 +0100
Message-ID: <3C2082E50F32E1459503A8E675E24EE4B0462A@icex3.ic.ac.uk>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: a simple list
Thread-Index: AcZyK/dzjjq5MVIDSh6qoueq//6Yfw==
From: "Guffens, Vincent" <v.guffens@imperial.ac.uk>
To: <grub-devel@gnu.org>
X-OriginalArrivalTime: 07 May 2006 23:14:19.0186 (UTC)
	FILETIME=[F7B87920:01C6722B]
Subject: a simple list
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
X-List-Received-Date: Sun, 07 May 2006 23:14:23 -0000

This is a multi-part message in MIME format.

------_=_NextPart_001_01C6722B.F77884C3
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi,

I need to use a simple list to register the pci devices, drivers and so =
on. I notice that there are lists like that already in the code so what =
would you think about having a list.h file like that ?

/* A very simple list.
 *=20
 * If you want a list of struct myitem=20
 * you do
 *=20
 * struct myitem *item_list;
 *=20
 * where myitem MUST have its next pointer as the FIRST field
 *=20
 * and you can then add, delete the EL item,
 * grub_add_list (&item_list, el);
 * grub_del_list (&item_list, el);
 *
 * or call HOOK(item) for each element of the list=20
 * grub_iterate_list (item_list, hook);
 *
 * This brk version will point el to the list item for which=20
 * HOOK(EL) returns a non-null value
 * grub_iterate_list_brk (item_list, hook, el);
 *
 */

struct obj {
  struct obj *next; /* MUST BE FIRST */
};

#define grub_del_list(list, el) _grub_del_list((struct obj**) list, =
(struct obj*) el)=20
#define grub_add_list(list, el) _grub_add_list((struct obj**) list, =
(struct obj*) el)=20
#define grub_find_list(list, el) \
  (typeof(list)) _grub_find_list((struct obj*) list, (struct obj*) el)=20
#define grub_iterate_list(list, func) \
  {typeof(list) el =3D list; while (el) {func(el); el=3Del->next;}}
#define grub_iterate_list_brk(list, func, it) \
  {typeof(list) el =3D list; it =3D 0; \
    while (el) {if (func(el)) {it =3D el; break;} el=3Del->next; }}

static inline struct obj*  _grub_find_list (struct obj *list, struct obj =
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

------_=_NextPart_001_01C6722B.F77884C3
Content-Type: text/html;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 3.2//EN">
<HTML>
<HEAD>
<META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; =
charset=3Diso-8859-1">
<META NAME=3D"Generator" CONTENT=3D"MS Exchange Server version =
6.5.7226.0">
<TITLE>a simple list</TITLE>
</HEAD>
<BODY>
<!-- Converted from text/plain format -->

<P><FONT SIZE=3D2>Hi,<BR>
<BR>
I need to use a simple list to register the pci devices, drivers and so =
on. I notice that there are lists like that already in the code so what =
would you think about having a list.h file like that ?<BR>
<BR>
/* A very simple list.<BR>
&nbsp;*<BR>
&nbsp;* If you want a list of struct myitem<BR>
&nbsp;* you do<BR>
&nbsp;*<BR>
&nbsp;* struct myitem *item_list;<BR>
&nbsp;*<BR>
&nbsp;* where myitem MUST have its next pointer as the FIRST field<BR>
&nbsp;*<BR>
&nbsp;* and you can then add, delete the EL item,<BR>
&nbsp;* grub_add_list (&amp;item_list, el);<BR>
&nbsp;* grub_del_list (&amp;item_list, el);<BR>
&nbsp;*<BR>
&nbsp;* or call HOOK(item) for each element of the list<BR>
&nbsp;* grub_iterate_list (item_list, hook);<BR>
&nbsp;*<BR>
&nbsp;* This brk version will point el to the list item for which<BR>
&nbsp;* HOOK(EL) returns a non-null value<BR>
&nbsp;* grub_iterate_list_brk (item_list, hook, el);<BR>
&nbsp;*<BR>
&nbsp;*/<BR>
<BR>
struct obj {<BR>
&nbsp; struct obj *next; /* MUST BE FIRST */<BR>
};<BR>
<BR>
#define grub_del_list(list, el) _grub_del_list((struct obj**) list, =
(struct obj*) el)<BR>
#define grub_add_list(list, el) _grub_add_list((struct obj**) list, =
(struct obj*) el)<BR>
#define grub_find_list(list, el) \<BR>
&nbsp; (typeof(list)) _grub_find_list((struct obj*) list, (struct obj*) =
el)<BR>
#define grub_iterate_list(list, func) \<BR>
&nbsp; {typeof(list) el =3D list; while (el) {func(el); =
el=3Del-&gt;next;}}<BR>
#define grub_iterate_list_brk(list, func, it) \<BR>
&nbsp; {typeof(list) el =3D list; it =3D 0; \<BR>
&nbsp;&nbsp;&nbsp; while (el) {if (func(el)) {it =3D el; break;} =
el=3Del-&gt;next; }}<BR>
<BR>
static inline struct obj*&nbsp; _grub_find_list (struct obj *list, =
struct obj *el)<BR>
{<BR>
&nbsp; struct obj *it =3D list;<BR>
&nbsp; for (it =3D list; it; it=3Dit-&gt;next)<BR>
&nbsp; {<BR>
&nbsp;&nbsp;&nbsp; if (it =3D=3D el) return el;<BR>
&nbsp; }<BR>
&nbsp; return 0;<BR>
};<BR>
<BR>
static inline void _grub_add_list (struct obj **list, struct obj =
*el)<BR>
{<BR>
&nbsp; if ( (!el) || (_grub_find_list (*list, el)) )<BR>
&nbsp;&nbsp;&nbsp; return;<BR>
&nbsp;<BR>
&nbsp; el-&gt;next =3D *list;<BR>
&nbsp; *list =3D el;<BR>
};<BR>
<BR>
static inline void _grub_del_list (struct obj **list, struct obj =
*el)<BR>
{<BR>
&nbsp; struct obj **p;<BR>
&nbsp; struct obj *q;<BR>
<BR>
&nbsp; for (p =3D list, q =3D *p; q; p =3D &amp;(q-&gt;next), q =3D =
q-&gt;next)<BR>
&nbsp;&nbsp;&nbsp; if (q =3D=3D el)<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *p =3D q-&gt;next;<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; break;<BR>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<BR>
};<BR>
</FONT>
</P>

</BODY>
</HTML>
------_=_NextPart_001_01C6722B.F77884C3--


