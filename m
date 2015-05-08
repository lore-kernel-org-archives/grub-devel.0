Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yqg6p-0002ZK-4X
	for mharc-grub-devel@gnu.org; Fri, 08 May 2015 07:06:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57674)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yqg6k-0002Yw-8Y
	for grub-devel@gnu.org; Fri, 08 May 2015 07:06:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yqg6g-000865-2F
	for grub-devel@gnu.org; Fri, 08 May 2015 07:06:18 -0400
Received: from mail-qg0-x22b.google.com ([2607:f8b0:400d:c04::22b]:36674)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Yqg6f-00085v-TF
	for grub-devel@gnu.org; Fri, 08 May 2015 07:06:13 -0400
Received: by qgeb100 with SMTP id b100so34459519qge.3
	for <grub-devel@gnu.org>; Fri, 08 May 2015 04:06:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=J0d0GEw/dXjkx0jeyDFz4ZGg7ZJdlQUG0/iyMiakhpY=;
	b=N5/QuA3z+uIYiPgs8ltrn3R3s8I0f9qI+x6NisbkL8s7csGxYKpmJVJ0rx+3TP8aKC
	gcImEsedDGWP/OmT7X2ZJu5B87qzYNuHca7/mMswnKN6KfZDvj9b/3See9vapRdMV1hl
	5+OqHL0wpqgje5iFhGB4zLiJ/wZtcSopkMz+y1qijA75X1X51WCDpboUbVOJISvPFIt4
	wMHXYYig9pCewVJTd4uBHjPUMZ91cmyBEn7imCV6PHTmYAk93va7d7tDIq5BZI82eI3h
	VTsyGxkAXzg+KlXppy2gMTPQEhYs1E0n4WMrx+GMqBMlDVBHINMx2N30wVXzpitOGlR1
	yDXQ==
MIME-Version: 1.0
X-Received: by 10.140.146.19 with SMTP id 19mr4270675qhs.74.1431083173628;
	Fri, 08 May 2015 04:06:13 -0700 (PDT)
Received: by 10.140.142.79 with HTTP; Fri, 8 May 2015 04:06:13 -0700 (PDT)
In-Reply-To: <CAEaD8JOVmj8EemMNUZmjNT0eGA=Odc6W9k6zB04aXsJimrcVgw@mail.gmail.com>
References: <20150429154801.GA7715@aepfle.de>
	<CAEaD8JNkLUg5_k-VEerK39kyPVAuLBHEL93BryyiCVu7EwzRkg@mail.gmail.com>
	<20150429162800.GA32494@aepfle.de>
	<CAEaD8JONcdttsSYvNYNLEXedCqnGti8aMY2Hu+W9DQXaZ5h6Xg@mail.gmail.com>
	<20150429164921.GA9393@aepfle.de> <554B7A74.7010404@gmail.com>
	<20150507145426.GA26929@aepfle.de> <554B7DBA.8060501@gmail.com>
	<CAA91j0Uw+7tk+zSnpttHKihNseagR8eGDUOfVtWwf1+6GOXByQ@mail.gmail.com>
	<554B830A.8040400@gmail.com> <20150508100958.GA13979@aepfle.de>
	<CAEaD8JOVmj8EemMNUZmjNT0eGA=Odc6W9k6zB04aXsJimrcVgw@mail.gmail.com>
Date: Fri, 8 May 2015 14:06:13 +0300
Message-ID: <CAA91j0UKCR6mGeQSBGFhYzBBwvfL6FcnOkxio-z3gmG66Gt0Uw@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::22b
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
X-List-Received-Date: Fri, 08 May 2015 11:06:21 -0000

On Fri, May 8, 2015 at 1:57 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> On May 8, 2015 12:10 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
>>
>> On Thu, May 07, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>>
>> > most other firmwares like EFI or BIOS look for boot image at hardcoded
>> > place e.g. MBR or ESP at predefined locations or uses NVRAM. The troub=
le
>> > with passing this info from dom0 is that it's difficult to discover fo=
r
>> > grub-install where to put image, in some cases this would even make
>> > install impossible without modifying dom0. I feel like location which
>> > changes all the time would create more confusion that hardcoded locati=
on
>> > (E.g. I ran grub-install but my system still uses old GRUB)
>>
>> What do you expect from grub-install in a PV guest? Whatever it does
>> today its result will be a noop. All that needs to be done is to write
>> /boot/grub2/grub.cfg. In a PV guest grub2 is the firmware (kernel=3D in
>> domU.cfg), and the NVRAM is the cmdline (extra=3D in domU.cfg).
>>
> That's not the plan which is pushed by xen guys. They propose to make gru=
b
> stored on dom0 to just load grub from a predefined place in domU. This I.=
a.
> allows easier upgrade of bootloader for distros as they don't have to wor=
ry
> about dom0 having very old grub.

that's fine but you need to be able to confgure at least disk on which
guest grub is located, even if path to binary is fixed. How do you do
it wihout passing some information to dom0 grub?

> Also if cmdline is nvram then please tell me how to modify it from domU.
>> Olaf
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
>

