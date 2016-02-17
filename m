Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aVvUU-0007oM-2I
	for mharc-grub-devel@gnu.org; Wed, 17 Feb 2016 01:21:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59081)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aVvUR-0007me-FE
	for grub-devel@gnu.org; Wed, 17 Feb 2016 01:21:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aVvUQ-00041E-5z
	for grub-devel@gnu.org; Wed, 17 Feb 2016 01:21:31 -0500
Received: from mail-io0-x22b.google.com ([2607:f8b0:4001:c06::22b]:35983)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aVvUP-00040S-VP
	for grub-devel@gnu.org; Wed, 17 Feb 2016 01:21:30 -0500
Received: by mail-io0-x22b.google.com with SMTP id l127so26237085iof.3
	for <grub-devel@gnu.org>; Tue, 16 Feb 2016 22:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=0D+kka01t9rlKKBFqO8dsCobKWQYH8GlhfHQ5H8coMw=;
	b=vUY5mJFiMic/R+Kv7bE5uX+ahsShB92JgYmJmyhBGKA3OXQvviRt4DM8bdgJqZdnlf
	UPEWSHbJAO0oviMh7UfNJbkGhJMkIBn22uBqLVxYbmAiSGid0g2KmwUux4RjcvzzhrRM
	snXJKc94SJPCCWUMbJivEzbXHrwpfauy0tckXPFPrQHPl1gIshg5SoHap0UKOwCjoTH9
	6UU96JgvmX8k2wpuQAW6f7MKG9aO/aRw2IqLRZb5NuaD4o3jjvdr6YiI7qy+nImur4Df
	0R33yDttl2MFu1gEAsJwP9sZDJ7etXIFzb6Y1fFG8UvoCfaqepf3tIqMdSf/xDPhhi+/
	qEOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=0D+kka01t9rlKKBFqO8dsCobKWQYH8GlhfHQ5H8coMw=;
	b=LpxhK1RGkYhPCbxkMSCx1cpEoDQxZQVmEpNDv7kGeq4CmgE5/BIEtfcSW1/vGl3YMt
	79Jz2zeJA75cPSqzmKCduwi29BNEsFtFFNdMyh9inLhpayViTFau+Ft9KD/gwQgwNDV8
	xFdFss2EY47tKVd2a9Tb+LGuPTM8TfUuSbQswYSsdJKJ0e+ZwDtg5BMxg9In9Tjiey7T
	1FcMcO/Hc1y7nMilortlPRz5BI3PtvD5rs0CGPrwuODxlndq/kyd6iIYVRR5Iw1gUwsq
	N+P+nrGIbHIEUArsEljvlrpNSajjqmRtdnIWqBRgDLhbDbbxhDQHq4K8MzAB56tYUxvj
	14sA==
X-Gm-Message-State: AG10YOT2FXHv+d2vRqQMQSrW4tEgRZRKrWpLsWpI7hbXko8c37f9g6IviZpTVvXCAesFqOCUs4dd1VranmLXdA==
MIME-Version: 1.0
X-Received: by 10.107.138.36 with SMTP id m36mr2060576iod.82.1455690089474;
	Tue, 16 Feb 2016 22:21:29 -0800 (PST)
Received: by 10.107.141.71 with HTTP; Tue, 16 Feb 2016 22:21:29 -0800 (PST)
In-Reply-To: <56C3E7EB.7080606@gmail.com>
References: <1455563481-87543-1-git-send-email-eric.snowberg@oracle.com>
	<CAA91j0X3aN0=12Zyx_NTCbFGKLbJPwo54Bg4sQeSTh8XieDz-g@mail.gmail.com>
	<A929A9FD-A74B-4EE8-B1E4-FE4050FAC19B@oracle.com>
	<56C3E7EB.7080606@gmail.com>
Date: Wed, 17 Feb 2016 09:21:29 +0300
Message-ID: <CAA91j0X-8mVx0zF9W0z2fv44gAnxzkppXDtFYXxfrKD7Mzbq4w@mail.gmail.com>
Subject: Re: [PATCH] sparc64: fix OF path names for sun4v systems
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22b
Cc: Daniel Kiper <daniel.kiper@oracle.com>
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
X-List-Received-Date: Wed, 17 Feb 2016 06:21:32 -0000

On Wed, Feb 17, 2016 at 6:24 AM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
> 17.02.2016 05:02, Eric Snowberg =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>
>>> On Feb 16, 2016, at 1:16 AM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
>>>
>>> On Mon, Feb 15, 2016 at 10:11 PM, Eric Snowberg
>>> <eric.snowberg@oracle.com> wrote:
>>>> Fix the open firmware path property for sun4v SPARC systems. These
>>>> platforms do not have a /sas/ within their path.  Over time
>>>> different OF addressing schemes have been supported. There
>>>> is no generic addressing scheme that works across every HBA.
>>>>
>>>> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>>>> ---
>>>> grub-core/osdep/linux/ofpath.c |  192 ++++++++++++++++++++++++++++++++=
+++++++-
>>>> 1 files changed, 190 insertions(+), 2 deletions(-)
>>>>
>>>> diff --git a/grub-core/osdep/linux/ofpath.c b/grub-core/osdep/linux/of=
path.c
>>>> index a79682a..de51c57 100644
>>>> --- a/grub-core/osdep/linux/ofpath.c
>>>> +++ b/grub-core/osdep/linux/ofpath.c
>>> ...
>>>> @@ -444,6 +525,111 @@ of_path_of_scsi(const char *sys_devname __attrib=
ute__((unused)), const char *dev
>>>>     }
>>>>   else
>>>>     {
>>>> +#ifdef __sparc__
>>>> +      int vendor =3D 0, device_id =3D 0;
>>>> +      check_hba_identifiers(sysfs_path, &vendor, &device_id);
>>>> +
>>>> +      if (vendor =3D=3D 0x1000) /* LSI Logic Vendor ID */
>>>> +        {
>>>> +           /* Over time different OF addressing schemes have been sup=
ported */
>>>> +           /* There is no generic addressing scheme that works across=
 */
>>>> +           /* every HBA */
>>>> +          switch (device_id)
>>>> +            {
>>>> +            case 0x30: /* Rhea, Jasper 320, LSI53C1020/1030 */
>>>> +            case 0x50: /* SAS-1068E                         */
>>>> +            case 0x56: /* SAS-1064E                         */
>>>> +            case 0x58: /* Pandora SAS-1068E                 */
>>>> +            case 0x5d: /* Aspen, Invader, LSI SAS-3108      */
>>>> +            case 0x79: /* Niwot, SAS 2108                   */
>>>
>>> That really does not scale. Can we enumerate device aliases and take
>>> diskN and cdromN? So that we do not need to duplicate OBP logic?
>>>
>>
>> Do you have an idea in mind on how to do this differently to make it sca=
le better?  This patch will default to the old disk@N for unknown HBAs.  I =
agree it doesn=E2=80=99t scale that well, but new HBAs for SPARC with OF su=
pport don't come out that often.
>>
>> Before this patch, there isn=E2=80=99t a single SAS HBA that is enumerat=
ed correctly on SPARC.  I went back 10 years and believe I have added every=
 HBA with OF support.  This isn=E2=80=99t duplicating OBP logic.  The final=
 part of the device path is vendor specific.  OBP does not control that par=
t of the path, it just uses it.  Unfortunately there isn=E2=80=99t a standa=
rd. This code only gets run during setup/install (not boot) to return the p=
ath for OBP to use.
>>
>> You mentioned cdroms being enumerated with cdromN.  I believe that type =
of enumeration stopped with IDE drives.  A USB cdrom would be enumerated so=
mething like this:
>>
>> /pci@308/pci@1/usb@0/hub@1/storage@1/disk@0
>>
>> So the function that runs during boot: check_string_removable does not i=
dentify the cdrom properly.
>>
>> I=E2=80=99m open to making any changes to this patch if you have some id=
eas in mind. I tried to base it off of what was already in ofpath.c and I h=
ave some follow on patches coming the rely on this path being correct.
>>
>
> I mean to read device aliases created by OBP (those displayed by
> devalias OBP command).
>
> disk0 /pci@308/pci@1/usb@0/hub@1/storage@1/disk@0
> ...

Here is example

    Node 0xf022d638
        screen:  '/pci@400/pci@1/pci@0/pci@7/pci@0/display@0'
        mouse:
'/pci@400/pci@1/pci@0/pci@8/pci@0/usb@0,2/hub@2/device@4/mouse@1'
        disk7:  '/pci@700/pci@1/pci@0/pci@0/@0/disk@p3'
        disk6:  '/pci@700/pci@1/pci@0/pci@0/@0/disk@p2'
        disk5:  '/pci@700/pci@1/pci@0/pci@0/@0/disk@p1'
        disk4:  '/pci@700/pci@1/pci@0/pci@0/@0/disk@p0'
        scsi1:  '/pci@700/pci@1/pci@0/pci@0/@0'
        net3:  '/pci@600/pci@2/pci@0/pci@3/network@0,1'
        net2:  '/pci@600/pci@2/pci@0/pci@3/network@0'
        rcdrom:
'/pci@400/pci@1/pci@0/pci@8/pci@0/usb@0,2/hub@2/hub@3/storage@2/disk@0'
        rkeyboard:
'/pci@400/pci@1/pci@0/pci@8/pci@0/usb@0,2/hub@2/device@4/keyboard@0'
        rscreen:  '/pci@400/pci@1/pci@0/pci@7/pci@0/display@0:r1280x1024x60=
'
        net1:  '/pci@400/pci@1/pci@0/pci@2/network@0,1'
        net0:  '/pci@400/pci@1/pci@0/pci@2/network@0'
        net:  '/pci@400/pci@1/pci@0/pci@2/network@0'
        disk3:  '/pci@400/pci@1/pci@0/pci@0/@0/disk@p3'
        disk2:  '/pci@400/pci@1/pci@0/pci@0/@0/disk@p2'
        disk1:  '/pci@400/pci@1/pci@0/pci@0/@0/disk@p1'
        disk0:  '/pci@400/pci@1/pci@0/pci@0/@0/disk@p0'
        disk:  '/pci@400/pci@1/pci@0/pci@0/@0/disk@p0'
        scsi0:  '/pci@400/pci@1/pci@0/pci@0/@0'
        scsi:  '/pci@400/pci@1/pci@0/pci@0/@0'
        virtual-console:  '/virtual-devices@100/console@1'
        name:  'aliases'

