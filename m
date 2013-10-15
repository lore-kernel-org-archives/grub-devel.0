Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VWBE2-0002jV-NE
	for mharc-grub-devel@gnu.org; Tue, 15 Oct 2013 16:28:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40092)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWBDv-0002jI-Fw
	for grub-devel@gnu.org; Tue, 15 Oct 2013 16:28:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWBDl-0004mE-NA
	for grub-devel@gnu.org; Tue, 15 Oct 2013 16:28:11 -0400
Received: from [50.115.112.57] (port=19532 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VWBDl-0004lN-Eu
	for grub-devel@gnu.org; Tue, 15 Oct 2013 16:28:01 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:62544
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VWBDh-000W47-J0
	for grub-devel@gnu.org; Tue, 15 Oct 2013 14:27:57 -0600
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <525D9F46.70703@gmail.com>
Date: Tue, 15 Oct 2013 14:27:57 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <3AB8C0BB-79CB-457B-A842-85FBEAFD953E@colorremedies.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
	<04468BB2-5F2D-47BA-8CFC-7C5604FBE315@colorremedies.com>
	<525C5902.3050104@gmail.com>
	<20131015063327.4f44ced2@opensuse.site>
	<F80C3F37-5BF7-4A23-B136-DA23413CFCEB@colorremedies.com>
	<20131015205844.661393b1@opensuse.site>
	<5DE05F7F-50B6-4726-9341-B8532A10FD56@colorremedies.com>
	<525D9F46.70703@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1510)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - slmp-550-94.slc.westdc.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - colorremedies.com
X-Get-Message-Sender-Via: slmp-550-94.slc.westdc.net: authenticated_id:
	whatever@colorremedies.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 50.115.112.57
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
X-List-Received-Date: Tue, 15 Oct 2013 20:28:17 -0000


On Oct 15, 2013, at 2:02 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

> On 15.10.2013 21:47, Chris Murphy wrote:
>>=20
>> On Oct 15, 2013, at 10:58 AM, Andrey Borzenkov <arvidjaar@gmail.com> =
wrote:
>>=20
>>>=20
>>> I do not know whether it was the case in the past, but today there =
is
>>> *no* difference between using absolute or relative form.
>>=20
>> There is a difference because I have a case where one works and the =
other doesn't. But I think some regression has occurred, because this =
case is a subvol that won't mount relative to its top level subvolume =
set as the default subvolume; it can still be mounted with absolute =
path.
>>=20
>> http://www.mail-archive.com/linux-btrfs@vger.kernel.org/msg27979.html
>>=20
> This is about kernel. Not GRUB. GRUB doesn't follow over-fancy =
features
> like those.

I understand that, but as a matter of follow-up to Andrey's post which =
was not directly related to GRUB, I thought it was appropriate to point =
out the unexpected behavior I'm seeing. And btrfs-progs is discussed at =
linux-btrfs@, not just kernel issues.

It's an open question for me, now, whether set-default is really working =
the way it's supposed to. For all I know it changes things on-disk in a =
way that also affects GRUB behavior contrary to expectations. So I think =
it's reasonable to be sure the expectations are properly aligned, and go =
from there.

The regression testing I've done is not close to exhaustive but the =
behavior I'm seeing in GRUB and in booted linux, are different from =
behaviors maybe two or three years ago. So the fact both have changed =
behaviors might be a bug that's in common and worth exploring.


Chris Murphy


