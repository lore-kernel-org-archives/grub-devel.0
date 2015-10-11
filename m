Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZmqVp-0002wp-FX
	for mharc-grub-devel@gnu.org; Thu, 15 Oct 2015 17:56:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53462)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ZlJoI-0007OF-V7
	for grub-devel@gnu.org; Sun, 11 Oct 2015 12:49:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ZlJoD-0003Ck-SZ
	for grub-devel@gnu.org; Sun, 11 Oct 2015 12:49:22 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:24934)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ZlJoD-0003Cb-Ly
	for grub-devel@gnu.org; Sun, 11 Oct 2015 12:49:17 -0400
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t9BGnDjj016619
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Sun, 11 Oct 2015 16:49:13 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.13.8/8.13.8) with ESMTP id t9BGnCc8012766
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Sun, 11 Oct 2015 16:49:13 GMT
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id t9BGnCoO024644
	for <grub-devel@gnu.org>; Sun, 11 Oct 2015 16:49:12 GMT
Received: from dhcp-rmdc-twvpn-1-vpnpool-10-159-68-122.vpn.oracle.com
	(/10.159.68.122) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Sun, 11 Oct 2015 09:49:11 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 8.2 \(2104\))
Subject: Re: [PATCH] sparc64: boot performance improvements
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <CAEaD8JO_HhOFL4+mvuuCkof7oWZNng7UafqaVVRi8V_vJoTT+A@mail.gmail.com>
Date: Sun, 11 Oct 2015 10:49:26 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <AAC5BFB1-BE38-4FFC-B987-74BE717058AE@oracle.com>
References: <1444153184-252565-1-git-send-email-eric.snowberg@oracle.com>
	<CAA91j0WMXOr6YYwExEeXrmrzBpsUQEX01_0F4AOhj8AqtsOV9Q@mail.gmail.com>
	<B89AC4A1-1609-4B05-8432-C0A5C81E45F3@oracle.com>
	<CAA91j0UDWupwdksuEthYHLZt0NdHa_MRJRUFOF=b4NCGKKrgYg@mail.gmail.com>
	<3853568C-8AB7-46F3-A022-26EAD4438CF2@oracle.com>
	<CAEaD8JO_HhOFL4+mvuuCkof7oWZNng7UafqaVVRi8V_vJoTT+A@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.2104)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Sun, 11 Oct 2015 16:49:24 -0000


> On Oct 10, 2015, at 1:35 AM, Vladimir 'phcoder' Serbinenko =
<phcoder@gmail.com> wrote:
>=20
>=20
> Le 10 oct. 2015 3:31 AM, "Eric Snowberg" <eric.snowberg@oracle.com> a =
=C3=A9crit :
> >
> >
> > > On Oct 9, 2015, at 12:50 AM, Andrei Borzenkov =
<arvidjaar@gmail.com> wrote:
> > >
> > > On Thu, Oct 8, 2015 at 2:20 AM, Eric Snowberg =
<eric.snowberg@oracle.com> wrote:
> > >>
> > >>> On Oct 7, 2015, at 2:36 AM, Andrei Borzenkov =
<arvidjaar@gmail.com> wrote:
> > >>>
> > >>> On Tue, Oct 6, 2015 at 8:39 PM, Eric Snowberg =
<eric.snowberg@oracle.com> wrote:
> > >>>> Keep of devices open.  This can save 6 - 7 seconds per open =
call and
> > >>>> can decrease boot times from over 10 minutes to 29 seconds on
> > >>>> larger SPARC systems.  The open/close calls with some vendors'
> > >>>> SAS controllers cause the entire card to be reinitialized after
> > >>>> each close.
> > >>>>
> > >>>
> > >>> Is it necessary to close these handles before launching kernel?
> > >>
> > >> On SPARC hardware it is not necessary.  I would be interested to =
hear if it is necessary on other IEEE1275 platforms.
> > >>
> > >>> It sounds like it can accumulate quite a lot of them - are there =
any
> > >>> memory limits/restrictions? Also your patch is rather generic =
and so
> > >>> applies to any IEEE1275 platform, I think some of them may have =
less
> > >>> resources. Just trying to understand what run-time cost is.
> > >>
> > >> The most I have seen are two entries in the linked list.  So the =
additional memory requirements are very small.  I have tried this on a =
T2000, T4, and T5.
> > >
> > > I thought you were speaking about *larger* SPARC servers :)
> > >
> > > Anyway I'd still prefer if this would be explicitly restricted to
> > > Oracle servers. Please look at
> > > grub-core/kern/ieee1275/cmain.c:grub_ieee1275_find_options() if =
new
> > > quirk can be added to detect your platform(s).
> > >
> >
> > That makes sense, I=E2=80=99ll restrict it to all sun4v equipment.
> >
> Not good enough. Some of sun4v probably have the bug I told about in =
the other e-mail

I can get access to every sun4v platform.  Could you provide any =
additional information on which sun4v systems had this failure.  If so, =
I=E2=80=99ll try to submit a fix for that problem as well.  It seems =
like there could be a better way to handle this than resetting the SAS =
or SATA HBA before each read operation.

There are many problems with the upstream grub2 implementation for =
sun4v.  I will be submitting additional follow on patches, since it =
currently will not even boot to the grub menu.  My intention is to get =
grub2 working on every sun4v platform.


> > >
> > >>
> > >> The path name sent into the grub_ieee1275_open function is not =
consistent throughout the code, even though it is referencing the same =
device.  Originally I tried having a global containing the path sent =
into grub_ieee1275_open, but this failed due to the various ways of =
referencing the same device name.  That is why I added the linked list =
just to be safe.  Caching the grub_ieee1275_ihandle_t this way saves a =
significant amount of time, since OF calls are expensive.  We were =
seeing the same device opened 50+ times in the process of displaying the =
grub menu and then launching the kernel.
> > >>
> > >>>
> > >>>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> > >>>> ---
> > >>>> grub-core/kern/ieee1275/ieee1275.c |   39 =
++++++++++++++++++++++++++++++++++++
> > >>>> 1 files changed, 39 insertions(+), 0 deletions(-)
> > >>>>
> > >>>> diff --git a/grub-core/kern/ieee1275/ieee1275.c =
b/grub-core/kern/ieee1275/ieee1275.c
> > >>>> index 9821702..30f973b 100644
> > >>>> --- a/grub-core/kern/ieee1275/ieee1275.c
> > >>>> +++ b/grub-core/kern/ieee1275/ieee1275.c
> > >>>> @@ -19,11 +19,24 @@
> > >>>>
> > >>>> #include <grub/ieee1275/ieee1275.h>
> > >>>> #include <grub/types.h>
> > >>>> +#include <grub/misc.h>
> > >>>> +#include <grub/list.h>
> > >>>> +#include <grub/mm.h>
> > >>>>
> > >>>> #define IEEE1275_PHANDLE_INVALID  ((grub_ieee1275_cell_t) -1)
> > >>>> #define IEEE1275_IHANDLE_INVALID  ((grub_ieee1275_cell_t) 0)
> > >>>> #define IEEE1275_CELL_INVALID     ((grub_ieee1275_cell_t) -1)
> > >>>>
> > >>>> +struct grub_of_opened_device
> > >>>> +{
> > >>>> +  struct grub_of_opened_device *next;
> > >>>> +  struct grub_of_opened_device **prev;
> > >>>> +  grub_ieee1275_ihandle_t ihandle;
> > >>>> +  char *path;
> > >>>> +};
> > >>>> +
> > >>>> +static struct grub_of_opened_device *grub_of_opened_devices;
> > >>>> +
> > >>>>
> > >>>>
> > >>>> int
> > >>>> @@ -452,6 +465,18 @@ grub_ieee1275_open (const char *path, =
grub_ieee1275_ihandle_t *result)
> > >>>>  }
> > >>>>  args;
> > >>>>
> > >>>> +  struct grub_of_opened_device *dev;
> > >>>> +
> > >>>> +  FOR_LIST_ELEMENTS(dev, grub_of_opened_devices)
> > >>>> +    if (grub_strcmp(dev->path, path) =3D=3D 0)
> > >>>> +      break;
> > >>>> +
> > >>>> +  if (dev)
> > >>>> +  {
> > >>>> +    *result =3D dev->ihandle;
> > >>>> +    return 0;
> > >>>> +  }
> > >>>> +
> > >>>>  INIT_IEEE1275_COMMON (&args.common, "open", 1, 1);
> > >>>>  args.path =3D (grub_ieee1275_cell_t) path;
> > >>>>
> > >>>> @@ -460,6 +485,11 @@ grub_ieee1275_open (const char *path, =
grub_ieee1275_ihandle_t *result)
> > >>>>  *result =3D args.result;
> > >>>>  if (args.result =3D=3D IEEE1275_IHANDLE_INVALID)
> > >>>>    return -1;
> > >>>> +
> > >>>> +  dev =3D grub_zalloc(sizeof(struct grub_of_opened_device));
> > >>>
> > >>> Error check
> > >>
> > >> I=E2=80=99ll resubmit V2 with this change
> > >>
> > >>
> > >>
> > >>>> +  dev->path =3D grub_strdup(path);
> > >>>
> > >>> Ditto
> > >>>
> > >>
> > >> I=E2=80=99ll resubmit V2 with this change
> > >>
> > >>
> > >>>> +  dev->ihandle =3D args.result;
> > >>>> +  grub_list_push(GRUB_AS_LIST_P (&grub_of_opened_devices), =
GRUB_AS_LIST (dev));
> > >>>>  return 0;
> > >>>> }
> > >>>>
> > >>>> @@ -473,6 +503,15 @@ grub_ieee1275_close =
(grub_ieee1275_ihandle_t ihandle)
> > >>>>  }
> > >>>>  args;
> > >>>>
> > >>>> +  struct grub_of_opened_device *dev;
> > >>>> +
> > >>>> +  FOR_LIST_ELEMENTS(dev, grub_of_opened_devices)
> > >>>> +    if (dev->ihandle =3D=3D ihandle)
> > >>>> +      break;
> > >>>> +
> > >>>> +  if (dev)
> > >>>> +    return 0;
> > >>>> +
> > >>>
> > >>> How can we come here (i.e. can we get open handle without =
grub_ieee1275_open)?
> > >>>
> > >>
> > >> I don=E2=80=99t see it being possible with SPARC and would assume =
other platforms could not get there either. I=E2=80=99m not familiar =
with the other IEEE1275 platforms to know if this would be appropriate, =
but If there isn=E2=80=99t a platform that needs this close function, =
could the function be changed to do nothing but return 0?
> > >>
> > >>
> > >>
> > >>>>  INIT_IEEE1275_COMMON (&args.common, "close", 1, 0);
> > >>>>  args.ihandle =3D ihandle;
> > >>>>
> > >>>> --
> > >>>> 1.7.1
> > >>>>
> > >>>>
> > >>>> _______________________________________________
> > >>>> Grub-devel mailing list
> > >>>> Grub-devel@gnu.org
> > >>>> https://lists.gnu.org/mailman/listinfo/grub-devel
> > >>>
> > >>> _______________________________________________
> > >>> Grub-devel mailing list
> > >>> Grub-devel@gnu.org
> > >>> https://lists.gnu.org/mailman/listinfo/grub-devel
> > >>
> > >>
> > >> _______________________________________________
> > >> Grub-devel mailing list
> > >> Grub-devel@gnu.org
> > >> https://lists.gnu.org/mailman/listinfo/grub-devel
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


