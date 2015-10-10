Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZkwjG-0006Ph-6A
	for mharc-grub-devel@gnu.org; Sat, 10 Oct 2015 12:10:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50003)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zkogf-0001nD-8R
	for grub-devel@gnu.org; Sat, 10 Oct 2015 03:35:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zkogd-0000GG-0U
	for grub-devel@gnu.org; Sat, 10 Oct 2015 03:35:25 -0400
Received: from mail-wi0-x22b.google.com ([2a00:1450:400c:c05::22b]:38720)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zkogc-0000GC-NV
	for grub-devel@gnu.org; Sat, 10 Oct 2015 03:35:22 -0400
Received: by wiclk2 with SMTP id lk2so92503279wic.1
	for <grub-devel@gnu.org>; Sat, 10 Oct 2015 00:35:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=XFukeOFaPfKpqIDTXLRZiP0QKfaubuoCCXPa2dXFAO8=;
	b=IQFB5i0A5Rt4X6vCrW7Mgw7uiOHw9xaGNGBbIBwV/0Sr00+YvMl5qlJh1U7PiWe0P9
	exCDiK4ZRMFFGJNfmNJJbgWBt4L+IcuN7cubdbWyRggnvB3uViS5SfOLDRPe4UISsl1z
	xyMaZa8/z4xYH5TVYepJZq0KjlmbQrz68enUu95F8dPZeZS3yPz0eksGviiFytYYVGrQ
	LDeMhdsgxX3sb9xhd63GQlGVYwgHA0OVpIGVd6hABOB9w8qi52M3onwj+ciY2w5xIPZr
	KoVpDDRmydVlWv+YdbrkiGsB3mi3Nk5yJbGKU6CDZ6rGJAe0/vbAjFgXxM/JezMPq61V
	2fsA==
MIME-Version: 1.0
X-Received: by 10.180.11.1 with SMTP id m1mr3299548wib.69.1444462522213; Sat,
	10 Oct 2015 00:35:22 -0700 (PDT)
Received: by 10.27.126.212 with HTTP; Sat, 10 Oct 2015 00:35:21 -0700 (PDT)
Received: by 10.27.126.212 with HTTP; Sat, 10 Oct 2015 00:35:21 -0700 (PDT)
In-Reply-To: <3853568C-8AB7-46F3-A022-26EAD4438CF2@oracle.com>
References: <1444153184-252565-1-git-send-email-eric.snowberg@oracle.com>
	<CAA91j0WMXOr6YYwExEeXrmrzBpsUQEX01_0F4AOhj8AqtsOV9Q@mail.gmail.com>
	<B89AC4A1-1609-4B05-8432-C0A5C81E45F3@oracle.com>
	<CAA91j0UDWupwdksuEthYHLZt0NdHa_MRJRUFOF=b4NCGKKrgYg@mail.gmail.com>
	<3853568C-8AB7-46F3-A022-26EAD4438CF2@oracle.com>
Date: Sat, 10 Oct 2015 09:35:21 +0200
Message-ID: <CAEaD8JO_HhOFL4+mvuuCkof7oWZNng7UafqaVVRi8V_vJoTT+A@mail.gmail.com>
Subject: Re: [PATCH] sparc64: boot performance improvements
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c26682872ad30521bb2381
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 10 Oct 2015 07:35:27 -0000

--001a11c26682872ad30521bb2381
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 10 oct. 2015 3:31 AM, "Eric Snowberg" <eric.snowberg@oracle.com> a
=C3=A9crit :
>
>
> > On Oct 9, 2015, at 12:50 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:
> >
> > On Thu, Oct 8, 2015 at 2:20 AM, Eric Snowberg <eric.snowberg@oracle.com=
>
wrote:
> >>
> >>> On Oct 7, 2015, at 2:36 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:
> >>>
> >>> On Tue, Oct 6, 2015 at 8:39 PM, Eric Snowberg <
eric.snowberg@oracle.com> wrote:
> >>>> Keep of devices open.  This can save 6 - 7 seconds per open call and
> >>>> can decrease boot times from over 10 minutes to 29 seconds on
> >>>> larger SPARC systems.  The open/close calls with some vendors'
> >>>> SAS controllers cause the entire card to be reinitialized after
> >>>> each close.
> >>>>
> >>>
> >>> Is it necessary to close these handles before launching kernel?
> >>
> >> On SPARC hardware it is not necessary.  I would be interested to hear
if it is necessary on other IEEE1275 platforms.
> >>
> >>> It sounds like it can accumulate quite a lot of them - are there any
> >>> memory limits/restrictions? Also your patch is rather generic and so
> >>> applies to any IEEE1275 platform, I think some of them may have less
> >>> resources. Just trying to understand what run-time cost is.
> >>
> >> The most I have seen are two entries in the linked list.  So the
additional memory requirements are very small.  I have tried this on a
T2000, T4, and T5.
> >
> > I thought you were speaking about *larger* SPARC servers :)
> >
> > Anyway I'd still prefer if this would be explicitly restricted to
> > Oracle servers. Please look at
> > grub-core/kern/ieee1275/cmain.c:grub_ieee1275_find_options() if new
> > quirk can be added to detect your platform(s).
> >
>
> That makes sense, I=E2=80=99ll restrict it to all sun4v equipment.
>
Not good enough. Some of sun4v probably have the bug I told about in the
other e-mail
> >
> >>
> >> The path name sent into the grub_ieee1275_open function is not
consistent throughout the code, even though it is referencing the same
device.  Originally I tried having a global containing the path sent into
grub_ieee1275_open, but this failed due to the various ways of referencing
the same device name.  That is why I added the linked list just to be
safe.  Caching the grub_ieee1275_ihandle_t this way saves a significant
amount of time, since OF calls are expensive.  We were seeing the same
device opened 50+ times in the process of displaying the grub menu and then
launching the kernel.
> >>
> >>>
> >>>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> >>>> ---
> >>>> grub-core/kern/ieee1275/ieee1275.c |   39
++++++++++++++++++++++++++++++++++++
> >>>> 1 files changed, 39 insertions(+), 0 deletions(-)
> >>>>
> >>>> diff --git a/grub-core/kern/ieee1275/ieee1275.c
b/grub-core/kern/ieee1275/ieee1275.c
> >>>> index 9821702..30f973b 100644
> >>>> --- a/grub-core/kern/ieee1275/ieee1275.c
> >>>> +++ b/grub-core/kern/ieee1275/ieee1275.c
> >>>> @@ -19,11 +19,24 @@
> >>>>
> >>>> #include <grub/ieee1275/ieee1275.h>
> >>>> #include <grub/types.h>
> >>>> +#include <grub/misc.h>
> >>>> +#include <grub/list.h>
> >>>> +#include <grub/mm.h>
> >>>>
> >>>> #define IEEE1275_PHANDLE_INVALID  ((grub_ieee1275_cell_t) -1)
> >>>> #define IEEE1275_IHANDLE_INVALID  ((grub_ieee1275_cell_t) 0)
> >>>> #define IEEE1275_CELL_INVALID     ((grub_ieee1275_cell_t) -1)
> >>>>
> >>>> +struct grub_of_opened_device
> >>>> +{
> >>>> +  struct grub_of_opened_device *next;
> >>>> +  struct grub_of_opened_device **prev;
> >>>> +  grub_ieee1275_ihandle_t ihandle;
> >>>> +  char *path;
> >>>> +};
> >>>> +
> >>>> +static struct grub_of_opened_device *grub_of_opened_devices;
> >>>> +
> >>>>
> >>>>
> >>>> int
> >>>> @@ -452,6 +465,18 @@ grub_ieee1275_open (const char *path,
grub_ieee1275_ihandle_t *result)
> >>>>  }
> >>>>  args;
> >>>>
> >>>> +  struct grub_of_opened_device *dev;
> >>>> +
> >>>> +  FOR_LIST_ELEMENTS(dev, grub_of_opened_devices)
> >>>> +    if (grub_strcmp(dev->path, path) =3D=3D 0)
> >>>> +      break;
> >>>> +
> >>>> +  if (dev)
> >>>> +  {
> >>>> +    *result =3D dev->ihandle;
> >>>> +    return 0;
> >>>> +  }
> >>>> +
> >>>>  INIT_IEEE1275_COMMON (&args.common, "open", 1, 1);
> >>>>  args.path =3D (grub_ieee1275_cell_t) path;
> >>>>
> >>>> @@ -460,6 +485,11 @@ grub_ieee1275_open (const char *path,
grub_ieee1275_ihandle_t *result)
> >>>>  *result =3D args.result;
> >>>>  if (args.result =3D=3D IEEE1275_IHANDLE_INVALID)
> >>>>    return -1;
> >>>> +
> >>>> +  dev =3D grub_zalloc(sizeof(struct grub_of_opened_device));
> >>>
> >>> Error check
> >>
> >> I=E2=80=99ll resubmit V2 with this change
> >>
> >>
> >>
> >>>> +  dev->path =3D grub_strdup(path);
> >>>
> >>> Ditto
> >>>
> >>
> >> I=E2=80=99ll resubmit V2 with this change
> >>
> >>
> >>>> +  dev->ihandle =3D args.result;
> >>>> +  grub_list_push(GRUB_AS_LIST_P (&grub_of_opened_devices),
GRUB_AS_LIST (dev));
> >>>>  return 0;
> >>>> }
> >>>>
> >>>> @@ -473,6 +503,15 @@ grub_ieee1275_close (grub_ieee1275_ihandle_t
ihandle)
> >>>>  }
> >>>>  args;
> >>>>
> >>>> +  struct grub_of_opened_device *dev;
> >>>> +
> >>>> +  FOR_LIST_ELEMENTS(dev, grub_of_opened_devices)
> >>>> +    if (dev->ihandle =3D=3D ihandle)
> >>>> +      break;
> >>>> +
> >>>> +  if (dev)
> >>>> +    return 0;
> >>>> +
> >>>
> >>> How can we come here (i.e. can we get open handle without
grub_ieee1275_open)?
> >>>
> >>
> >> I don=E2=80=99t see it being possible with SPARC and would assume othe=
r
platforms could not get there either. I=E2=80=99m not familiar with the oth=
er
IEEE1275 platforms to know if this would be appropriate, but If there isn=
=E2=80=99t
a platform that needs this close function, could the function be changed to
do nothing but return 0?
> >>
> >>
> >>
> >>>>  INIT_IEEE1275_COMMON (&args.common, "close", 1, 0);
> >>>>  args.ihandle =3D ihandle;
> >>>>
> >>>> --
> >>>> 1.7.1
> >>>>
> >>>>
> >>>> _______________________________________________
> >>>> Grub-devel mailing list
> >>>> Grub-devel@gnu.org
> >>>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>>
> >>> _______________________________________________
> >>> Grub-devel mailing list
> >>> Grub-devel@gnu.org
> >>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a11c26682872ad30521bb2381
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A010 oct. 2015 3:31 AM, &quot;Eric Snowberg&quot; &lt;<a href=3D"mail=
to:eric.snowberg@oracle.com">eric.snowberg@oracle.com</a>&gt; a =C3=A9crit=
=C2=A0:<br>
&gt;<br>
&gt;<br>
&gt; &gt; On Oct 9, 2015, at 12:50 AM, Andrei Borzenkov &lt;<a href=3D"mail=
to:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br>
&gt; &gt;<br>
&gt; &gt; On Thu, Oct 8, 2015 at 2:20 AM, Eric Snowberg &lt;<a href=3D"mail=
to:eric.snowberg@oracle.com">eric.snowberg@oracle.com</a>&gt; wrote:<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; On Oct 7, 2015, at 2:36 AM, Andrei Borzenkov &lt;<a href=
=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; On Tue, Oct 6, 2015 at 8:39 PM, Eric Snowberg &lt;<a href=
=3D"mailto:eric.snowberg@oracle.com">eric.snowberg@oracle.com</a>&gt; wrote=
:<br>
&gt; &gt;&gt;&gt;&gt; Keep of devices open.=C2=A0 This can save 6 - 7 secon=
ds per open call and<br>
&gt; &gt;&gt;&gt;&gt; can decrease boot times from over 10 minutes to 29 se=
conds on<br>
&gt; &gt;&gt;&gt;&gt; larger SPARC systems.=C2=A0 The open/close calls with=
 some vendors&#39;<br>
&gt; &gt;&gt;&gt;&gt; SAS controllers cause the entire card to be reinitial=
ized after<br>
&gt; &gt;&gt;&gt;&gt; each close.<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Is it necessary to close these handles before launching k=
ernel?<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; On SPARC hardware it is not necessary.=C2=A0 I would be inter=
ested to hear if it is necessary on other IEEE1275 platforms.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; It sounds like it can accumulate quite a lot of them - ar=
e there any<br>
&gt; &gt;&gt;&gt; memory limits/restrictions? Also your patch is rather gen=
eric and so<br>
&gt; &gt;&gt;&gt; applies to any IEEE1275 platform, I think some of them ma=
y have less<br>
&gt; &gt;&gt;&gt; resources. Just trying to understand what run-time cost i=
s.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; The most I have seen are two entries in the linked list.=C2=
=A0 So the additional memory requirements are very small.=C2=A0 I have trie=
d this on a T2000, T4, and T5.<br>
&gt; &gt;<br>
&gt; &gt; I thought you were speaking about *larger* SPARC servers :)<br>
&gt; &gt;<br>
&gt; &gt; Anyway I&#39;d still prefer if this would be explicitly restricte=
d to<br>
&gt; &gt; Oracle servers. Please look at<br>
&gt; &gt; grub-core/kern/ieee1275/cmain.c:grub_ieee1275_find_options() if n=
ew<br>
&gt; &gt; quirk can be added to detect your platform(s).<br>
&gt; &gt;<br>
&gt;<br>
&gt; That makes sense, I=E2=80=99ll restrict it to all sun4v equipment.<br>
&gt;<br>
Not good enough. Some of sun4v probably have the bug I told about in the ot=
her e-mail<br>
&gt; &gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; The path name sent into the grub_ieee1275_open function is no=
t consistent throughout the code, even though it is referencing the same de=
vice.=C2=A0 Originally I tried having a global containing the path sent int=
o grub_ieee1275_open, but this failed due to the various ways of referencin=
g the same device name.=C2=A0 That is why I added the linked list just to b=
e safe.=C2=A0 Caching the grub_ieee1275_ihandle_t this way saves a signific=
ant amount of time, since OF calls are expensive.=C2=A0 We were seeing the =
same device opened 50+ times in the process of displaying the grub menu and=
 then launching the kernel.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; Signed-off-by: Eric Snowberg &lt;<a href=3D"mailto:er=
ic.snowberg@oracle.com">eric.snowberg@oracle.com</a>&gt;<br>
&gt; &gt;&gt;&gt;&gt; ---<br>
&gt; &gt;&gt;&gt;&gt; grub-core/kern/ieee1275/ieee1275.c |=C2=A0 =C2=A039 +=
+++++++++++++++++++++++++++++++++++<br>
&gt; &gt;&gt;&gt;&gt; 1 files changed, 39 insertions(+), 0 deletions(-)<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; diff --git a/grub-core/kern/ieee1275/ieee1275.c b/gru=
b-core/kern/ieee1275/ieee1275.c<br>
&gt; &gt;&gt;&gt;&gt; index 9821702..30f973b 100644<br>
&gt; &gt;&gt;&gt;&gt; --- a/grub-core/kern/ieee1275/ieee1275.c<br>
&gt; &gt;&gt;&gt;&gt; +++ b/grub-core/kern/ieee1275/ieee1275.c<br>
&gt; &gt;&gt;&gt;&gt; @@ -19,11 +19,24 @@<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; #include &lt;grub/ieee1275/ieee1275.h&gt;<br>
&gt; &gt;&gt;&gt;&gt; #include &lt;grub/types.h&gt;<br>
&gt; &gt;&gt;&gt;&gt; +#include &lt;grub/misc.h&gt;<br>
&gt; &gt;&gt;&gt;&gt; +#include &lt;grub/list.h&gt;<br>
&gt; &gt;&gt;&gt;&gt; +#include &lt;grub/mm.h&gt;<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; #define IEEE1275_PHANDLE_INVALID=C2=A0 ((grub_ieee127=
5_cell_t) -1)<br>
&gt; &gt;&gt;&gt;&gt; #define IEEE1275_IHANDLE_INVALID=C2=A0 ((grub_ieee127=
5_cell_t) 0)<br>
&gt; &gt;&gt;&gt;&gt; #define IEEE1275_CELL_INVALID=C2=A0 =C2=A0 =C2=A0((gr=
ub_ieee1275_cell_t) -1)<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; +struct grub_of_opened_device<br>
&gt; &gt;&gt;&gt;&gt; +{<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 struct grub_of_opened_device *next;<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 struct grub_of_opened_device **prev;<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 grub_ieee1275_ihandle_t ihandle;<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 char *path;<br>
&gt; &gt;&gt;&gt;&gt; +};<br>
&gt; &gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt; +static struct grub_of_opened_device *grub_of_opened_=
devices;<br>
&gt; &gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; int<br>
&gt; &gt;&gt;&gt;&gt; @@ -452,6 +465,18 @@ grub_ieee1275_open (const char *=
path, grub_ieee1275_ihandle_t *result)<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 }<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 args;<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 struct grub_of_opened_device *dev;<br>
&gt; &gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 FOR_LIST_ELEMENTS(dev, grub_of_opened_devices=
)<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 if (grub_strcmp(dev-&gt;path, path) =
=3D=3D 0)<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 break;<br>
&gt; &gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 if (dev)<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 {<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 *result =3D dev-&gt;ihandle;<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 return 0;<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 }<br>
&gt; &gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 INIT_IEEE1275_COMMON (&amp;args.common, &quot;o=
pen&quot;, 1, 1);<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 args.path =3D (grub_ieee1275_cell_t) path;<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; @@ -460,6 +485,11 @@ grub_ieee1275_open (const char *=
path, grub_ieee1275_ihandle_t *result)<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 *result =3D args.result;<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 if (args.result =3D=3D IEEE1275_IHANDLE_INVALID=
)<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 =C2=A0 return -1;<br>
&gt; &gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 dev =3D grub_zalloc(sizeof(struct grub_of_ope=
ned_device));<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Error check<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; I=E2=80=99ll resubmit V2 with this change<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 dev-&gt;path =3D grub_strdup(path);<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Ditto<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; I=E2=80=99ll resubmit V2 with this change<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 dev-&gt;ihandle =3D args.result;<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 grub_list_push(GRUB_AS_LIST_P (&amp;grub_of_o=
pened_devices), GRUB_AS_LIST (dev));<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 return 0;<br>
&gt; &gt;&gt;&gt;&gt; }<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; @@ -473,6 +503,15 @@ grub_ieee1275_close (grub_ieee12=
75_ihandle_t ihandle)<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 }<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 args;<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 struct grub_of_opened_device *dev;<br>
&gt; &gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 FOR_LIST_ELEMENTS(dev, grub_of_opened_devices=
)<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 if (dev-&gt;ihandle =3D=3D ihandle)<br=
>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 break;<br>
&gt; &gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 if (dev)<br>
&gt; &gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 return 0;<br>
&gt; &gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; How can we come here (i.e. can we get open handle without=
 grub_ieee1275_open)?<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; I don=E2=80=99t see it being possible with SPARC and would as=
sume other platforms could not get there either. I=E2=80=99m not familiar w=
ith the other IEEE1275 platforms to know if this would be appropriate, but =
If there isn=E2=80=99t a platform that needs this close function, could the=
 function be changed to do nothing but return 0?<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 INIT_IEEE1275_COMMON (&amp;args.common, &quot;c=
lose&quot;, 1, 0);<br>
&gt; &gt;&gt;&gt;&gt;=C2=A0 args.ihandle =3D ihandle;<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; --<br>
&gt; &gt;&gt;&gt;&gt; 1.7.1<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; _______________________________________________<br>
&gt; &gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt; &gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.=
org</a><br>
&gt; &gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/gru=
b-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; _______________________________________________<br>
&gt; &gt;&gt;&gt; Grub-devel mailing list<br>
&gt; &gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org<=
/a><br>
&gt; &gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-de=
vel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; _______________________________________________<br>
&gt; &gt;&gt; Grub-devel mailing list<br>
&gt; &gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><=
br>
&gt; &gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel"=
>https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">htt=
ps://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a11c26682872ad30521bb2381--

