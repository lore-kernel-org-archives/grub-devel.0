Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZkZTS-0003Je-3Q
	for mharc-grub-devel@gnu.org; Fri, 09 Oct 2015 11:20:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZkRVw-0004Hl-2v
	for grub-devel@gnu.org; Fri, 09 Oct 2015 02:50:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZkRVu-0000OM-NU
	for grub-devel@gnu.org; Fri, 09 Oct 2015 02:50:48 -0400
Received: from mail-vk0-x231.google.com ([2607:f8b0:400c:c05::231]:34133)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZkRVu-0000OH-HX
	for grub-devel@gnu.org; Fri, 09 Oct 2015 02:50:46 -0400
Received: by vkat63 with SMTP id t63so45842100vka.1
	for <grub-devel@gnu.org>; Thu, 08 Oct 2015 23:50:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=O3lbYDq04GwnnVxRfK4HgfWGHtO14dYvJK6GL4u10KI=;
	b=sLuIfVx4DD17aA1MJcBiGi+v43rMFyKtOAS/vjCgJ+3e+Ws4VvFeW7wCR1guEK8JG5
	pAQrJFUxDf+Xco56ejTsLNghbF68fajiO0TY/A6bAaNdLzdc6WTFtae3aaJXamAmI2Yf
	NJutaYswvnFMc3p9T64EppwtFDwXrILfd8as44XBNmVUi1XvqVHMJexaMUH1R4Gfm6mA
	Q06/yb0ZhHNgmyLocEOhOW40BXOdedZuwRJTSp4pfiC1Dg7IHTIZ7a4N/Zjh1v4kRtoH
	VlkdAeVQT0V2a+MwaM/x9eGofj25IDrMkmkjKI6QoJcBkN6BYhh1FVL1UzAFFiTNnxr0
	D1Zw==
MIME-Version: 1.0
X-Received: by 10.31.165.132 with SMTP id o126mr7680424vke.101.1444373446127; 
	Thu, 08 Oct 2015 23:50:46 -0700 (PDT)
Received: by 10.103.80.27 with HTTP; Thu, 8 Oct 2015 23:50:46 -0700 (PDT)
In-Reply-To: <B89AC4A1-1609-4B05-8432-C0A5C81E45F3@oracle.com>
References: <1444153184-252565-1-git-send-email-eric.snowberg@oracle.com>
	<CAA91j0WMXOr6YYwExEeXrmrzBpsUQEX01_0F4AOhj8AqtsOV9Q@mail.gmail.com>
	<B89AC4A1-1609-4B05-8432-C0A5C81E45F3@oracle.com>
Date: Fri, 9 Oct 2015 09:50:46 +0300
Message-ID: <CAA91j0UDWupwdksuEthYHLZt0NdHa_MRJRUFOF=b4NCGKKrgYg@mail.gmail.com>
Subject: Re: [PATCH] sparc64: boot performance improvements
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c05::231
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
X-List-Received-Date: Fri, 09 Oct 2015 06:50:49 -0000

On Thu, Oct 8, 2015 at 2:20 AM, Eric Snowberg <eric.snowberg@oracle.com> wr=
ote:
>
>> On Oct 7, 2015, at 2:36 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrote=
:
>>
>> On Tue, Oct 6, 2015 at 8:39 PM, Eric Snowberg <eric.snowberg@oracle.com>=
 wrote:
>>> Keep of devices open.  This can save 6 - 7 seconds per open call and
>>> can decrease boot times from over 10 minutes to 29 seconds on
>>> larger SPARC systems.  The open/close calls with some vendors'
>>> SAS controllers cause the entire card to be reinitialized after
>>> each close.
>>>
>>
>> Is it necessary to close these handles before launching kernel?
>
> On SPARC hardware it is not necessary.  I would be interested to hear if =
it is necessary on other IEEE1275 platforms.
>
>> It sounds like it can accumulate quite a lot of them - are there any
>> memory limits/restrictions? Also your patch is rather generic and so
>> applies to any IEEE1275 platform, I think some of them may have less
>> resources. Just trying to understand what run-time cost is.
>
> The most I have seen are two entries in the linked list.  So the addition=
al memory requirements are very small.  I have tried this on a T2000, T4, a=
nd T5.

I thought you were speaking about *larger* SPARC servers :)

Anyway I'd still prefer if this would be explicitly restricted to
Oracle servers. Please look at
grub-core/kern/ieee1275/cmain.c:grub_ieee1275_find_options() if new
quirk can be added to detect your platform(s).


>
> The path name sent into the grub_ieee1275_open function is not consistent=
 throughout the code, even though it is referencing the same device.  Origi=
nally I tried having a global containing the path sent into grub_ieee1275_o=
pen, but this failed due to the various ways of referencing the same device=
 name.  That is why I added the linked list just to be safe.  Caching the g=
rub_ieee1275_ihandle_t this way saves a significant amount of time, since O=
F calls are expensive.  We were seeing the same device opened 50+ times in =
the process of displaying the grub menu and then launching the kernel.
>
>>
>>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>>> ---
>>> grub-core/kern/ieee1275/ieee1275.c |   39 +++++++++++++++++++++++++++++=
+++++++
>>> 1 files changed, 39 insertions(+), 0 deletions(-)
>>>
>>> diff --git a/grub-core/kern/ieee1275/ieee1275.c b/grub-core/kern/ieee12=
75/ieee1275.c
>>> index 9821702..30f973b 100644
>>> --- a/grub-core/kern/ieee1275/ieee1275.c
>>> +++ b/grub-core/kern/ieee1275/ieee1275.c
>>> @@ -19,11 +19,24 @@
>>>
>>> #include <grub/ieee1275/ieee1275.h>
>>> #include <grub/types.h>
>>> +#include <grub/misc.h>
>>> +#include <grub/list.h>
>>> +#include <grub/mm.h>
>>>
>>> #define IEEE1275_PHANDLE_INVALID  ((grub_ieee1275_cell_t) -1)
>>> #define IEEE1275_IHANDLE_INVALID  ((grub_ieee1275_cell_t) 0)
>>> #define IEEE1275_CELL_INVALID     ((grub_ieee1275_cell_t) -1)
>>>
>>> +struct grub_of_opened_device
>>> +{
>>> +  struct grub_of_opened_device *next;
>>> +  struct grub_of_opened_device **prev;
>>> +  grub_ieee1275_ihandle_t ihandle;
>>> +  char *path;
>>> +};
>>> +
>>> +static struct grub_of_opened_device *grub_of_opened_devices;
>>> +
>>>
>>>
>>> int
>>> @@ -452,6 +465,18 @@ grub_ieee1275_open (const char *path, grub_ieee127=
5_ihandle_t *result)
>>>   }
>>>   args;
>>>
>>> +  struct grub_of_opened_device *dev;
>>> +
>>> +  FOR_LIST_ELEMENTS(dev, grub_of_opened_devices)
>>> +    if (grub_strcmp(dev->path, path) =3D=3D 0)
>>> +      break;
>>> +
>>> +  if (dev)
>>> +  {
>>> +    *result =3D dev->ihandle;
>>> +    return 0;
>>> +  }
>>> +
>>>   INIT_IEEE1275_COMMON (&args.common, "open", 1, 1);
>>>   args.path =3D (grub_ieee1275_cell_t) path;
>>>
>>> @@ -460,6 +485,11 @@ grub_ieee1275_open (const char *path, grub_ieee127=
5_ihandle_t *result)
>>>   *result =3D args.result;
>>>   if (args.result =3D=3D IEEE1275_IHANDLE_INVALID)
>>>     return -1;
>>> +
>>> +  dev =3D grub_zalloc(sizeof(struct grub_of_opened_device));
>>
>> Error check
>
> I=E2=80=99ll resubmit V2 with this change
>
>
>
>>> +  dev->path =3D grub_strdup(path);
>>
>> Ditto
>>
>
> I=E2=80=99ll resubmit V2 with this change
>
>
>>> +  dev->ihandle =3D args.result;
>>> +  grub_list_push(GRUB_AS_LIST_P (&grub_of_opened_devices), GRUB_AS_LIS=
T (dev));
>>>   return 0;
>>> }
>>>
>>> @@ -473,6 +503,15 @@ grub_ieee1275_close (grub_ieee1275_ihandle_t ihand=
le)
>>>   }
>>>   args;
>>>
>>> +  struct grub_of_opened_device *dev;
>>> +
>>> +  FOR_LIST_ELEMENTS(dev, grub_of_opened_devices)
>>> +    if (dev->ihandle =3D=3D ihandle)
>>> +      break;
>>> +
>>> +  if (dev)
>>> +    return 0;
>>> +
>>
>> How can we come here (i.e. can we get open handle without grub_ieee1275_=
open)?
>>
>
> I don=E2=80=99t see it being possible with SPARC and would assume other p=
latforms could not get there either.  I=E2=80=99m not familiar with the oth=
er IEEE1275 platforms to know if this would be appropriate, but If there is=
n=E2=80=99t a platform that needs this close function, could the function b=
e changed to do nothing but return 0?
>
>
>
>>>   INIT_IEEE1275_COMMON (&args.common, "close", 1, 0);
>>>   args.ihandle =3D ihandle;
>>>
>>> --
>>> 1.7.1
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

