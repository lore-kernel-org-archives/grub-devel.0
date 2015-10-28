Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZrNyi-0000oI-I5
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2015 06:29:12 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58645)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZrNyc-0000ft-6E
	for grub-devel@gnu.org; Wed, 28 Oct 2015 06:29:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZrNyW-0004h0-0g
	for grub-devel@gnu.org; Wed, 28 Oct 2015 06:29:06 -0400
Received: from mail-wi0-x230.google.com ([2a00:1450:400c:c05::230]:37473)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ZrNyV-0004gm-Ld
	for grub-devel@gnu.org; Wed, 28 Oct 2015 06:28:59 -0400
Received: by wicfv8 with SMTP id fv8so6921743wic.0
	for <grub-devel@gnu.org>; Wed, 28 Oct 2015 03:28:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=vA0k1g3OrmMzuyp8VZ36OkJJqAfCOgxOkZa1/mp6HK0=;
	b=QMI7aQgATX3iJckJMgfTUFYlr+YQIo6IsxFISylyqDQYiT7TVOe2JJxPtXeYbsPd8i
	ODBzgE1HtvdUbTdd5Sue3a9s6Wd+/Ecpa+GH6Xt/qQ7C9QKqRH+hTOOSN7ssx2oU3BF9
	0MlkxQg+7RVOgdd1Q7ScQ6glb1t3Wj1g51iVPOWH01RzJn6++D1+tNWcV78gnwZKOML0
	grz8UWjbv9gRbn3+bP9sCeO0cUKE0BvyxB09KGZv7c2BGk6DWCJgNSo7Rh58L5votgTX
	F1NU3zcMDHmhkIYTYIzFHfFcu/EWzaQ+gcqW2HXAUssf/0R+uCx6eb+l9e7b2vDQXnes
	uNCw==
MIME-Version: 1.0
X-Received: by 10.194.78.135 with SMTP id b7mr31135535wjx.67.1446028138764;
	Wed, 28 Oct 2015 03:28:58 -0700 (PDT)
Received: by 10.27.75.146 with HTTP; Wed, 28 Oct 2015 03:28:58 -0700 (PDT)
Received: by 10.27.75.146 with HTTP; Wed, 28 Oct 2015 03:28:58 -0700 (PDT)
In-Reply-To: <D9448F0E-4CA9-428C-8C27-75F40E4FCBD8@oracle.com>
References: <1444153184-252565-1-git-send-email-eric.snowberg@oracle.com>
	<CAA91j0WMXOr6YYwExEeXrmrzBpsUQEX01_0F4AOhj8AqtsOV9Q@mail.gmail.com>
	<B89AC4A1-1609-4B05-8432-C0A5C81E45F3@oracle.com>
	<CAA91j0UDWupwdksuEthYHLZt0NdHa_MRJRUFOF=b4NCGKKrgYg@mail.gmail.com>
	<3853568C-8AB7-46F3-A022-26EAD4438CF2@oracle.com>
	<CAEaD8JO_HhOFL4+mvuuCkof7oWZNng7UafqaVVRi8V_vJoTT+A@mail.gmail.com>
	<AAC5BFB1-BE38-4FFC-B987-74BE717058AE@oracle.com>
	<562CF356.5000603@gmail.com>
	<D9448F0E-4CA9-428C-8C27-75F40E4FCBD8@oracle.com>
Date: Wed, 28 Oct 2015 11:28:58 +0100
Message-ID: <CAEaD8JNrZNVRFPTUd6EnsSjbo3__dguONoOmxz9DvCxDNhL3qQ@mail.gmail.com>
Subject: Re: [PATCH] sparc64: boot performance improvements
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bd916b68bde5d052327a92e
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::230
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
X-List-Received-Date: Wed, 28 Oct 2015 10:29:09 -0000

--047d7bd916b68bde5d052327a92e
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 27 oct. 2015 5:34 PM, "Eric Snowberg" <eric.snowberg@oracle.com> a
=C3=A9crit :
>
>
> > On Oct 25, 2015, at 9:20 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko=
 <
phcoder@gmail.com> wrote:
> >
> > On 11.10.2015 18:49, Eric Snowberg wrote:
> >>
> >>> On Oct 10, 2015, at 1:35 AM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:
> >>>
> >>>
> >>> Le 10 oct. 2015 3:31 AM, "Eric Snowberg" <eric.snowberg@oracle.com> a
=C3=A9crit :
> >>>>
> >>>>
> >>>>> On Oct 9, 2015, at 12:50 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:
> >>>>>
> >>>>> On Thu, Oct 8, 2015 at 2:20 AM, Eric Snowberg <
eric.snowberg@oracle.com> wrote:
> >>>>>>
> >>>>>>> On Oct 7, 2015, at 2:36 AM, Andrei Borzenkov <arvidjaar@gmail.com=
>
wrote:
> >>>>>>>
> >>>>>>> On Tue, Oct 6, 2015 at 8:39 PM, Eric Snowberg <
eric.snowberg@oracle.com> wrote:
> >>>>>>>> Keep of devices open.  This can save 6 - 7 seconds per open call
and
> >>>>>>>> can decrease boot times from over 10 minutes to 29 seconds on
> >>>>>>>> larger SPARC systems.  The open/close calls with some vendors'
> >>>>>>>> SAS controllers cause the entire card to be reinitialized after
> >>>>>>>> each close.
> >>>>>>>>
> >>>>>>>
> >>>>>>> Is it necessary to close these handles before launching kernel?
> >>>>>>
> >>>>>> On SPARC hardware it is not necessary.  I would be interested to
hear if it is necessary on other IEEE1275 platforms.
> >>>>>>
> >>>>>>> It sounds like it can accumulate quite a lot of them - are there
any
> >>>>>>> memory limits/restrictions? Also your patch is rather generic and
so
> >>>>>>> applies to any IEEE1275 platform, I think some of them may have
less
> >>>>>>> resources. Just trying to understand what run-time cost is.
> >>>>>>
> >>>>>> The most I have seen are two entries in the linked list.  So the
additional memory requirements are very small.  I have tried this on a
T2000, T4, and T5.
> >>>>>
> >>>>> I thought you were speaking about *larger* SPARC servers :)
> >>>>>
> >>>>> Anyway I'd still prefer if this would be explicitly restricted to
> >>>>> Oracle servers. Please look at
> >>>>> grub-core/kern/ieee1275/cmain.c:grub_ieee1275_find_options() if new
> >>>>> quirk can be added to detect your platform(s).
> >>>>>
> >>>>
> >>>> That makes sense, I=E2=80=99ll restrict it to all sun4v equipment.
> >>>>
> >>> Not good enough. Some of sun4v probably have the bug I told about in
the other e-mail
> >>
> >> I can get access to every sun4v platform.  Could you provide any
additional information on which sun4v systems had this failure.  If so,
I=E2=80=99ll try to submit a fix for that problem as well.  It seems like t=
here
could be a better way to handle this than resetting the SAS or SATA HBA
before each read operation.
> >>
> >>
> > See http://permalink.gmane.org/gmane.comp.boot-loaders.grub.devel/10533
> > for holding open handle.
>
> The patch I submitted will prevent the same device from being opened
multiple times concurrently.   Just as the link above describes. The only
time this will not be the case is when grub references the same device name
differently.  For example I have seen on one system where it alternates
between the SAS WWN and the typical OpenBoot alias for the drive name.  I
intend on fixing this problem.  But so far with this system OpenBoot has
been able to handle it.
>
I tried to fix this some time ago. Unfortunately I didn't find a way to
reliably determine if 2 disks are the same. Canon doesn't add part after @
if they are not there. Comparing phandle considers devices on the same bus
as same device. How are you going to fix it?
Another question: can we have ihandle caching logic in ofdisk rather than
deep in open logic?
> The problem with the last_ihandle caching within ofdisk.c is that the
last_devpath pointer changes with each file open call.  So there really
isn=E2=80=99t much benefit, since the device will always be closed and reop=
ened,
since the disk->data pointer changes, even though it contains the same
string.  So on a typical boot, there are around 33 open and close calls
taking place.  This causes the SAS controller to be restarted 33 times.
With the patch I submitted, all the last_ihandle caching, could be removed.
>
Sounds like we can just replace comparing pointers with strcmp
> > Do you readily have a scenario when you need multiple handles open?
>
> The other problem my patch solves is where on some systems, grub will
walk the entire device tree and open every single device, multiple times. I
do not understand why it does this on some systems, but when it does, it
takes 20+ minutes before the grub menu appears.  With the patch I
submitted, the menu will appear in under 29 seconds on all sun4v systems.
>
It does so to resolve UUID. It usually means that hints have failed or
disks changed after last grub-install/mkconfig
> I have made a V2 patch with the changes Andrei recommended, where the
code will only be used on sun4v platforms.  I have tested it on almost
every generation of the sun4v platform.  I still have a few platforms to
go.   Please let me know how you want me to proceed with this V2 patch if
this testing looks promising.
>
Yes, definitely.
> > Can you try following naive optimisation:
> > diff --git a/grub-core/disk/ieee1275/ofdisk.c
> > b/grub-core/disk/ieee1275/ofdisk.c
> > index 331769b..34237f9 100644
> > --- a/grub-core/disk/ieee1275/ofdisk.c
> > +++ b/grub-core/disk/ieee1275/ofdisk.c
> > @@ -448,13 +448,6 @@ grub_ofdisk_open (const char *name, grub_disk_t
disk)
> > static void
> > grub_ofdisk_close (grub_disk_t disk)
> > {
> > -  if (disk->data =3D=3D last_devpath)
> > -    {
> > -      if (last_ihandle)
> > -       grub_ieee1275_close (last_ihandle);
> > -      last_ihandle =3D 0;
> > -      last_devpath =3D NULL;
> > -    }
> >   disk->data =3D 0;
> > }
>
> This optimization will not work.  It will cause the same device node to
be opened multiple times concurrently, which can lead to problems on some
sun4v systems.
>
>
> >
> >> There are many problems with the upstream grub2 implementation for
sun4v.  I will be submitting additional follow on patches, since it
currently will not even boot to the grub menu.  My intention is to get
grub2 working on every sun4v platform.
> >>
> > Could you start with
>
> I think something got cut off here.
>
I meant bug fixes can go in without waiting for this
> >>
> >>>>>
> >>>>>>
> >>>>>> The path name sent into the grub_ieee1275_open function is not
consistent throughout the code, even though it is referencing the same
device.  Originally I tried having a global containing the path sent into
grub_ieee1275_open, but this failed due to the various ways of referencing
the same device name.  That is why I added the linked list just to be
safe.  Caching the grub_ieee1275_ihandle_t this way saves a significant
amount of time, since OF calls are expensive.  We were seeing the same
device opened 50+ times in the process of displaying the grub menu and then
launching the kernel.
> >>>>>>
> >>>>>>>
> >>>>>>>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> >>>>>>>> ---
> >>>>>>>> grub-core/kern/ieee1275/ieee1275.c |   39
++++++++++++++++++++++++++++++++++++
> >>>>>>>> 1 files changed, 39 insertions(+), 0 deletions(-)
> >>>>>>>>
> >>>>>>>> diff --git a/grub-core/kern/ieee1275/ieee1275.c
b/grub-core/kern/ieee1275/ieee1275.c
> >>>>>>>> index 9821702..30f973b 100644
> >>>>>>>> --- a/grub-core/kern/ieee1275/ieee1275.c
> >>>>>>>> +++ b/grub-core/kern/ieee1275/ieee1275.c
> >>>>>>>> @@ -19,11 +19,24 @@
> >>>>>>>>
> >>>>>>>> #include <grub/ieee1275/ieee1275.h>
> >>>>>>>> #include <grub/types.h>
> >>>>>>>> +#include <grub/misc.h>
> >>>>>>>> +#include <grub/list.h>
> >>>>>>>> +#include <grub/mm.h>
> >>>>>>>>
> >>>>>>>> #define IEEE1275_PHANDLE_INVALID  ((grub_ieee1275_cell_t) -1)
> >>>>>>>> #define IEEE1275_IHANDLE_INVALID  ((grub_ieee1275_cell_t) 0)
> >>>>>>>> #define IEEE1275_CELL_INVALID     ((grub_ieee1275_cell_t) -1)
> >>>>>>>>
> >>>>>>>> +struct grub_of_opened_device
> >>>>>>>> +{
> >>>>>>>> +  struct grub_of_opened_device *next;
> >>>>>>>> +  struct grub_of_opened_device **prev;
> >>>>>>>> +  grub_ieee1275_ihandle_t ihandle;
> >>>>>>>> +  char *path;
> >>>>>>>> +};
> >>>>>>>> +
> >>>>>>>> +static struct grub_of_opened_device *grub_of_opened_devices;
> >>>>>>>> +
> >>>>>>>>
> >>>>>>>>
> >>>>>>>> int
> >>>>>>>> @@ -452,6 +465,18 @@ grub_ieee1275_open (const char *path,
grub_ieee1275_ihandle_t *result)
> >>>>>>>> }
> >>>>>>>> args;
> >>>>>>>>
> >>>>>>>> +  struct grub_of_opened_device *dev;
> >>>>>>>> +
> >>>>>>>> +  FOR_LIST_ELEMENTS(dev, grub_of_opened_devices)
> >>>>>>>> +    if (grub_strcmp(dev->path, path) =3D=3D 0)
> >>>>>>>> +      break;
> >>>>>>>> +
> >>>>>>>> +  if (dev)
> >>>>>>>> +  {
> >>>>>>>> +    *result =3D dev->ihandle;
> >>>>>>>> +    return 0;
> >>>>>>>> +  }
> >>>>>>>> +
> >>>>>>>> INIT_IEEE1275_COMMON (&args.common, "open", 1, 1);
> >>>>>>>> args.path =3D (grub_ieee1275_cell_t) path;
> >>>>>>>>
> >>>>>>>> @@ -460,6 +485,11 @@ grub_ieee1275_open (const char *path,
grub_ieee1275_ihandle_t *result)
> >>>>>>>> *result =3D args.result;
> >>>>>>>> if (args.result =3D=3D IEEE1275_IHANDLE_INVALID)
> >>>>>>>>   return -1;
> >>>>>>>> +
> >>>>>>>> +  dev =3D grub_zalloc(sizeof(struct grub_of_opened_device));
> >>>>>>>
> >>>>>>> Error check
> >>>>>>
> >>>>>> I=E2=80=99ll resubmit V2 with this change
> >>>>>>
> >>>>>>
> >>>>>>
> >>>>>>>> +  dev->path =3D grub_strdup(path);
> >>>>>>>
> >>>>>>> Ditto
> >>>>>>>
> >>>>>>
> >>>>>> I=E2=80=99ll resubmit V2 with this change
> >>>>>>
> >>>>>>
> >>>>>>>> +  dev->ihandle =3D args.result;
> >>>>>>>> +  grub_list_push(GRUB_AS_LIST_P (&grub_of_opened_devices),
GRUB_AS_LIST (dev));
> >>>>>>>> return 0;
> >>>>>>>> }
> >>>>>>>>
> >>>>>>>> @@ -473,6 +503,15 @@ grub_ieee1275_close
(grub_ieee1275_ihandle_t ihandle)
> >>>>>>>> }
> >>>>>>>> args;
> >>>>>>>>
> >>>>>>>> +  struct grub_of_opened_device *dev;
> >>>>>>>> +
> >>>>>>>> +  FOR_LIST_ELEMENTS(dev, grub_of_opened_devices)
> >>>>>>>> +    if (dev->ihandle =3D=3D ihandle)
> >>>>>>>> +      break;
> >>>>>>>> +
> >>>>>>>> +  if (dev)
> >>>>>>>> +    return 0;
> >>>>>>>> +
> >>>>>>>
> >>>>>>> How can we come here (i.e. can we get open handle without
grub_ieee1275_open)?
> >>>>>>>
> >>>>>>
> >>>>>> I don=E2=80=99t see it being possible with SPARC and would assume =
other
platforms could not get there either. I=E2=80=99m not familiar with the oth=
er
IEEE1275 platforms to know if this would be appropriate, but If there isn=
=E2=80=99t
a platform that needs this close function, could the function be changed to
do nothing but return 0?
> >>>>>>
> >>>>>>
> >>>>>>
> >>>>>>>> INIT_IEEE1275_COMMON (&args.common, "close", 1, 0);
> >>>>>>>> args.ihandle =3D ihandle;
> >>>>>>>>
> >>>>>>>> --
> >>>>>>>> 1.7.1
> >>>>>>>>
> >>>>>>>>
> >>>>>>>> _______________________________________________
> >>>>>>>> Grub-devel mailing list
> >>>>>>>> Grub-devel@gnu.org
> >>>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>>>>
> >>>>>>> _______________________________________________
> >>>>>>> Grub-devel mailing list
> >>>>>>> Grub-devel@gnu.org
> >>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>>>
> >>>>>>
> >>>>>> _______________________________________________
> >>>>>> Grub-devel mailing list
> >>>>>> Grub-devel@gnu.org
> >>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>>
> >>>>> _______________________________________________
> >>>>> Grub-devel mailing list
> >>>>> Grub-devel@gnu.org
> >>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>>>
> >>>>
> >>>> _______________________________________________
> >>>> Grub-devel mailing list
> >>>> Grub-devel@gnu.org
> >>>> https://lists.gnu.org/mailman/listinfo/grub-devel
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
> >>
> >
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

--047d7bd916b68bde5d052327a92e
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A027 oct. 2015 5:34 PM, &quot;Eric Snowberg&quot; &lt;<a href=3D"mail=
to:eric.snowberg@oracle.com">eric.snowberg@oracle.com</a>&gt; a =C3=A9crit=
=C2=A0:<br>
&gt;<br>
&gt;<br>
&gt; &gt; On Oct 25, 2015, at 9:20 AM, Vladimir &#39;=CF=86-coder/phcoder&#=
39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</=
a>&gt; wrote:<br>
&gt; &gt;<br>
&gt; &gt; On 11.10.2015 18:49, Eric Snowberg wrote:<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; On Oct 10, 2015, at 1:35 AM, Vladimir &#39;phcoder&#39; S=
erbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt=
; wrote:<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Le 10 oct. 2015 3:31 AM, &quot;Eric Snowberg&quot; &lt;<a=
 href=3D"mailto:eric.snowberg@oracle.com">eric.snowberg@oracle.com</a>&gt; =
a =C3=A9crit :<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt; On Oct 9, 2015, at 12:50 AM, Andrei Borzenkov &lt=
;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<=
br>
&gt; &gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt; On Thu, Oct 8, 2015 at 2:20 AM, Eric Snowberg &lt=
;<a href=3D"mailto:eric.snowberg@oracle.com">eric.snowberg@oracle.com</a>&g=
t; wrote:<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; On Oct 7, 2015, at 2:36 AM, Andrei Borzen=
kov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; =
wrote:<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; On Tue, Oct 6, 2015 at 8:39 PM, Eric Snow=
berg &lt;<a href=3D"mailto:eric.snowberg@oracle.com">eric.snowberg@oracle.c=
om</a>&gt; wrote:<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; Keep of devices open.=C2=A0 This can =
save 6 - 7 seconds per open call and<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; can decrease boot times from over 10 =
minutes to 29 seconds on<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; larger SPARC systems.=C2=A0 The open/=
close calls with some vendors&#39;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; SAS controllers cause the entire card=
 to be reinitialized after<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; each close.<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; Is it necessary to close these handles be=
fore launching kernel?<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt; On SPARC hardware it is not necessary.=C2=A0 =
I would be interested to hear if it is necessary on other IEEE1275 platform=
s.<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; It sounds like it can accumulate quite a =
lot of them - are there any<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; memory limits/restrictions? Also your pat=
ch is rather generic and so<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; applies to any IEEE1275 platform, I think=
 some of them may have less<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; resources. Just trying to understand what=
 run-time cost is.<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt; The most I have seen are two entries in the l=
inked list.=C2=A0 So the additional memory requirements are very small.=C2=
=A0 I have tried this on a T2000, T4, and T5.<br>
&gt; &gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt; I thought you were speaking about *larger* SPARC =
servers :)<br>
&gt; &gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt; Anyway I&#39;d still prefer if this would be expl=
icitly restricted to<br>
&gt; &gt;&gt;&gt;&gt;&gt; Oracle servers. Please look at<br>
&gt; &gt;&gt;&gt;&gt;&gt; grub-core/kern/ieee1275/cmain.c:grub_ieee1275_fin=
d_options() if new<br>
&gt; &gt;&gt;&gt;&gt;&gt; quirk can be added to detect your platform(s).<br=
>
&gt; &gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; That makes sense, I=E2=80=99ll restrict it to all sun=
4v equipment.<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt; Not good enough. Some of sun4v probably have the bug I to=
ld about in the other e-mail<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; I can get access to every sun4v platform.=C2=A0 Could you pro=
vide any additional information on which sun4v systems had this failure.=C2=
=A0 If so, I=E2=80=99ll try to submit a fix for that problem as well.=C2=A0=
 It seems like there could be a better way to handle this than resetting th=
e SAS or SATA HBA before each read operation.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt; See <a href=3D"http://permalink.gmane.org/gmane.comp.boot-loaders=
.grub.devel/10533">http://permalink.gmane.org/gmane.comp.boot-loaders.grub.=
devel/10533</a><br>
&gt; &gt; for holding open handle.<br>
&gt;<br>
&gt; The patch I submitted will prevent the same device from being opened m=
ultiple times concurrently.=C2=A0 =C2=A0Just as the link above describes. T=
he only time this will not be the case is when grub references the same dev=
ice name differently.=C2=A0 For example I have seen on one system where it =
alternates between the SAS WWN and the typical OpenBoot alias for the drive=
 name.=C2=A0 I intend on fixing this problem.=C2=A0 But so far with this sy=
stem OpenBoot has been able to handle it.<br>
&gt;<br>
I tried to fix this some time ago. Unfortunately I didn&#39;t find a way to=
 reliably determine if 2 disks are the same. Canon doesn&#39;t add part aft=
er @ if they are not there. Comparing phandle considers devices on the same=
 bus as same device. How are you going to fix it? <br>
Another question: can we have ihandle caching logic in ofdisk rather than d=
eep in open logic?<br>
&gt; The problem with the last_ihandle caching within ofdisk.c is that the =
last_devpath pointer changes with each file open call.=C2=A0 So there reall=
y isn=E2=80=99t much benefit, since the device will always be closed and re=
opened, since the disk-&gt;data pointer changes, even though it contains th=
e same string.=C2=A0 So on a typical boot, there are around 33 open and clo=
se calls taking place.=C2=A0 This causes the SAS controller to be restarted=
 33 times.=C2=A0 With the patch I submitted, all the last_ihandle caching, =
could be removed.<br>
&gt;<br>
Sounds like we can just replace comparing pointers with strcmp<br>
&gt; &gt; Do you readily have a scenario when you need multiple handles ope=
n?<br>
&gt;<br>
&gt; The other problem my patch solves is where on some systems, grub will =
walk the entire device tree and open every single device, multiple times. I=
 do not understand why it does this on some systems, but when it does, it t=
akes 20+ minutes before the grub menu appears.=C2=A0 With the patch I submi=
tted, the menu will appear in under 29 seconds on all sun4v systems.<br>
&gt;<br>
It does so to resolve UUID. It usually means that hints have failed or disk=
s changed after last grub-install/mkconfig<br>
&gt; I have made a V2 patch with the changes Andrei recommended, where the =
code will only be used on sun4v platforms.=C2=A0 I have tested it on almost=
 every generation of the sun4v platform.=C2=A0 I still have a few platforms=
 to go.=C2=A0 =C2=A0Please let me know how you want me to proceed with this=
 V2 patch if this testing looks promising.<br>
&gt;<br>
Yes, definitely. <br>
&gt; &gt; Can you try following naive optimisation:<br>
&gt; &gt; diff --git a/grub-core/disk/ieee1275/ofdisk.c<br>
&gt; &gt; b/grub-core/disk/ieee1275/ofdisk.c<br>
&gt; &gt; index 331769b..34237f9 100644<br>
&gt; &gt; --- a/grub-core/disk/ieee1275/ofdisk.c<br>
&gt; &gt; +++ b/grub-core/disk/ieee1275/ofdisk.c<br>
&gt; &gt; @@ -448,13 +448,6 @@ grub_ofdisk_open (const char *name, grub_dis=
k_t disk)<br>
&gt; &gt; static void<br>
&gt; &gt; grub_ofdisk_close (grub_disk_t disk)<br>
&gt; &gt; {<br>
&gt; &gt; -=C2=A0 if (disk-&gt;data =3D=3D last_devpath)<br>
&gt; &gt; -=C2=A0 =C2=A0 {<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 if (last_ihandle)<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_ieee1275_close (last_ihandle);<b=
r>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 last_ihandle =3D 0;<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 last_devpath =3D NULL;<br>
&gt; &gt; -=C2=A0 =C2=A0 }<br>
&gt; &gt;=C2=A0 =C2=A0disk-&gt;data =3D 0;<br>
&gt; &gt; }<br>
&gt;<br>
&gt; This optimization will not work.=C2=A0 It will cause the same device n=
ode to be opened multiple times concurrently, which can lead to problems on=
 some sun4v systems.<br>
&gt;<br>
&gt;<br>
&gt; &gt;<br>
&gt; &gt;&gt; There are many problems with the upstream grub2 implementatio=
n for sun4v.=C2=A0 I will be submitting additional follow on patches, since=
 it currently will not even boot to the grub menu.=C2=A0 My intention is to=
 get grub2 working on every sun4v platform.<br>
&gt; &gt;&gt;<br>
&gt; &gt; Could you start with<br>
&gt;<br>
&gt; I think something got cut off here.<br>
&gt;<br>
I meant bug fixes can go in without waiting for this<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt; The path name sent into the grub_ieee1275_ope=
n function is not consistent throughout the code, even though it is referen=
cing the same device.=C2=A0 Originally I tried having a global containing t=
he path sent into grub_ieee1275_open, but this failed due to the various wa=
ys of referencing the same device name.=C2=A0 That is why I added the linke=
d list just to be safe.=C2=A0 Caching the grub_ieee1275_ihandle_t this way =
saves a significant amount of time, since OF calls are expensive.=C2=A0 We =
were seeing the same device opened 50+ times in the process of displaying t=
he grub menu and then launching the kernel.<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; Signed-off-by: Eric Snowberg &lt;<a h=
ref=3D"mailto:eric.snowberg@oracle.com">eric.snowberg@oracle.com</a>&gt;<br=
>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; ---<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; grub-core/kern/ieee1275/ieee1275.c |=
=C2=A0 =C2=A039 ++++++++++++++++++++++++++++++++++++<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; 1 files changed, 39 insertions(+), 0 =
deletions(-)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; diff --git a/grub-core/kern/ieee1275/=
ieee1275.c b/grub-core/kern/ieee1275/ieee1275.c<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; index 9821702..30f973b 100644<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; --- a/grub-core/kern/ieee1275/ieee127=
5.c<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +++ b/grub-core/kern/ieee1275/ieee127=
5.c<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; @@ -19,11 +19,24 @@<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; #include &lt;grub/ieee1275/ieee1275.h=
&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; #include &lt;grub/types.h&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +#include &lt;grub/misc.h&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +#include &lt;grub/list.h&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +#include &lt;grub/mm.h&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; #define IEEE1275_PHANDLE_INVALID=C2=
=A0 ((grub_ieee1275_cell_t) -1)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; #define IEEE1275_IHANDLE_INVALID=C2=
=A0 ((grub_ieee1275_cell_t) 0)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; #define IEEE1275_CELL_INVALID=C2=A0 =
=C2=A0 =C2=A0((grub_ieee1275_cell_t) -1)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +struct grub_of_opened_device<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +{<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 struct grub_of_opened_device =
*next;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 struct grub_of_opened_device =
**prev;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 grub_ieee1275_ihandle_t ihand=
le;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 char *path;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +};<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +static struct grub_of_opened_device =
*grub_of_opened_devices;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; int<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; @@ -452,6 +465,18 @@ grub_ieee1275_op=
en (const char *path, grub_ieee1275_ihandle_t *result)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; }<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; args;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 struct grub_of_opened_device =
*dev;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 FOR_LIST_ELEMENTS(dev, grub_o=
f_opened_devices)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 if (grub_strcmp(dev-&g=
t;path, path) =3D=3D 0)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 break;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 if (dev)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 {<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 *result =3D dev-&gt;ih=
andle;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 return 0;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 }<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; INIT_IEEE1275_COMMON (&amp;args.commo=
n, &quot;open&quot;, 1, 1);<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; args.path =3D (grub_ieee1275_cell_t) =
path;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; @@ -460,6 +485,11 @@ grub_ieee1275_op=
en (const char *path, grub_ieee1275_ihandle_t *result)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; *result =3D args.result;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; if (args.result =3D=3D IEEE1275_IHAND=
LE_INVALID)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;=C2=A0 =C2=A0return -1;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 dev =3D grub_zalloc(sizeof(st=
ruct grub_of_opened_device));<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; Error check<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt; I=E2=80=99ll resubmit V2 with this change<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 dev-&gt;path =3D grub_strdup(=
path);<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; Ditto<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt; I=E2=80=99ll resubmit V2 with this change<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 dev-&gt;ihandle =3D args.resu=
lt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 grub_list_push(GRUB_AS_LIST_P=
 (&amp;grub_of_opened_devices), GRUB_AS_LIST (dev));<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; return 0;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; }<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; @@ -473,6 +503,15 @@ grub_ieee1275_cl=
ose (grub_ieee1275_ihandle_t ihandle)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; }<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; args;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 struct grub_of_opened_device =
*dev;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 FOR_LIST_ELEMENTS(dev, grub_o=
f_opened_devices)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 if (dev-&gt;ihandle =
=3D=3D ihandle)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 break;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 if (dev)<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 return 0;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; +<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; How can we come here (i.e. can we get ope=
n handle without grub_ieee1275_open)?<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt; I don=E2=80=99t see it being possible with SP=
ARC and would assume other platforms could not get there either. I=E2=80=99=
m not familiar with the other IEEE1275 platforms to know if this would be a=
ppropriate, but If there isn=E2=80=99t a platform that needs this close fun=
ction, could the function be changed to do nothing but return 0?<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; INIT_IEEE1275_COMMON (&amp;args.commo=
n, &quot;close&quot;, 1, 0);<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; args.ihandle =3D ihandle;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; --<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; 1.7.1<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; _____________________________________=
__________<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org"=
>Grub-devel@gnu.org</a><br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mail=
man/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel<=
/a><br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; _________________________________________=
______<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Gru=
b-devel@gnu.org</a><br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/=
listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><=
br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt; _____________________________________________=
__<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-de=
vel@gnu.org</a><br>
&gt; &gt;&gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/list=
info/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;&gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;&gt; _______________________________________________<b=
r>
&gt; &gt;&gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt; &gt;&gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@=
gnu.org</a><br>
&gt; &gt;&gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo=
/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt;&gt;&gt;&gt; _______________________________________________<br>
&gt; &gt;&gt;&gt;&gt; Grub-devel mailing list<br>
&gt; &gt;&gt;&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.=
org</a><br>
&gt; &gt;&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/gru=
b-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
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
&gt; &gt;&gt;<br>
&gt; &gt;<br>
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

--047d7bd916b68bde5d052327a92e--

