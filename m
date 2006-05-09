Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FdZER-0004KO-CZ
	for mharc-grub-devel@gnu.org; Tue, 09 May 2006 16:54:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FdZEP-0004K9-Rg
	for grub-devel@gnu.org; Tue, 09 May 2006 16:54:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FdZEN-0004Jw-Sn
	for grub-devel@gnu.org; Tue, 09 May 2006 16:54:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FdZEN-0004Jt-NR
	for grub-devel@gnu.org; Tue, 09 May 2006 16:54:55 -0400
Received: from [212.27.42.28] (helo=smtp2-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FdYss-0007PR-NV
	for grub-devel@gnu.org; Tue, 09 May 2006 16:32:43 -0400
Received: from yoda (std93-4-82-229-216-106.fbx.proxad.net [82.229.216.106])
	by smtp2-g19.free.fr (Postfix) with ESMTP id 2D5C36D495
	for <grub-devel@gnu.org>; Tue,  9 May 2006 22:31:31 +0200 (CEST)
From: =?iso-8859-1?Q?Eric_Salom=E9?= <esalome@ctx.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Tue, 9 May 2006 22:31:30 +0200
Message-ID: <000b01c673a7$8e74cdb0$0b00a8c0@yoda>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Tue, 09 May 2006 20:54:58 -0000

Hi Vincent,

I picked up your email from the archive as I didn't received it yet.

As you see, it's very easy with a simple #define to create simple code
for simple cases and yet be powerful for more complex cases :
#define grub_iterate_list_brk(list, func, context, it) \
  {typeof(list) el =3D list; it =3D 0; \
    while (el) {if (func(context, el)) {it =3D el; break;} =
el=3Del->next; }}

that you can call with=20

grub_iterate_list_brk(grub_devices, compare, dev, it);

with the simpliest compare function between two devices, and you get
in-line functions nearly as simpler as the one you wrote.

But let's try this :

item * grub_iterate_list_brk (item * start,=20
		void * (*fct) (void * a, void * b), void * search) {
	while (start && fct(search, (void *) start)) start =3D
start->next;
	return start ? start : (item *) fct(search, NULL);
}

that you can call with :

it =3D (dev *) grub_iterate_list_brk((item *) grub_devices,=20
				devcompare, device);

You are not in-lining functions (that makes the code smaller) and this
is a simple devcompare function to see how it works :

void * devcompare (dev * a, dev * b) {
	if (b =3D=3D NULL) return NULL;
	if (a =3D=3D NULL) return NULL;
	return (void *) strcmp (a->name, b->name);
}

Which is 3 line long but still is readable ... and yet powerful :

If (b =3D=3D NULL) return NULL;
You have ended the list and didn't find a match ? grub_iterate_list_brk
let the compare function choose what it likes to return as a result :
Can be NULL (not found)
Can be a default value
Can be the "best" item picked out of the iteration process that matches
best the criteria; as you like :-)

If (a =3D=3D NULL) return NULL;
What happens then ? if you call grub_iterate_list_brk with no criteria
(device =3D=3D NULL), than it assumes you want any item and returns the
first item in the list. That's good behaviour and only a small overhead
in devcompare.

Return (void *) strcmp (a->name, b->name);=20
Grub_iterate_list_brk return the item for which the compare function
returns 0 (or NULL), so that you can easily write :
Return (void *) (
	a->id - b->id
   || a->magic - b-> magic
   || strcmp(a->name, b->name) );

 =20
Is that what you were looking for ?

PS: Sorry folks for my previous emails sent in html : it sent lots of
useless blank lines for nothing.
________________________________________
Eric Salom=E9 =96 Paris, France

From:=20
vincent guffens
Subject:=20
Re: RE : a simple list
Date:=20
Tue, 09 May 2006 10:08:24 +0100
User-agent:=20
Debian Thunderbird 1.0.7 (X11/20051017)

Thank you for this information. Adding the concept of context is indeed
the right idea. I was doing it as follows

void function (grub_device_t dev)
{
 grub_device_t it;
 auto int look_for_dev (grub_device_t);

  int look_for_dev (grub_device_t grub_device_t other_dev)
  {
     return compare (dev, other_dev)
  }

grub_iterate_list_brk (grub_devices, look_for_dev, it);
}

but it has to be compared with something like

void function (grub_device_t dev)
{
  grub_device_t it =3D grub_devices;

  while (it)
  {
     if ( compare (dev, it) )
       break;
  }
}


which is obviously simpler. Maybe the only two functions that are really
needed are add and del ?




