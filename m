Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VVocz-00086w-Od
	for mharc-grub-devel@gnu.org; Mon, 14 Oct 2013 16:20:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41442)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVocq-00085p-Hj
	for grub-devel@gnu.org; Mon, 14 Oct 2013 16:20:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVocj-0007PZ-7s
	for grub-devel@gnu.org; Mon, 14 Oct 2013 16:20:24 -0400
Received: from [50.115.112.57] (port=40781 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VVoci-0007PP-VW
	for grub-devel@gnu.org; Mon, 14 Oct 2013 16:20:17 -0400
Received: from c-67-165-243-162.hsd1.co.comcast.net ([67.165.243.162]:55307
	helo=[192.168.1.126])
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.80.1) (envelope-from <lists@colorremedies.com>)
	id 1VVoch-0046it-3i
	for grub-devel@gnu.org; Mon, 14 Oct 2013 14:20:15 -0600
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: booting btrfs
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <525C4615.5080803@gmail.com>
Date: Mon, 14 Oct 2013 14:20:14 -0600
Content-Transfer-Encoding: quoted-printable
Message-Id: <4B3D9706-740B-49A2-8314-FF3893071A12@colorremedies.com>
References: <0C284942-C2D0-4520-93B1-3982E6AA38DF@colorremedies.com>
	<525AF8CD.7050100@gmail.com>
	<F443F299-87EC-4862-8662-A95989134A67@colorremedies.com>
	<525B2D55.8060502@gmail.com>
	<339EF7EB-F50A-47F6-99BA-F46ABFECCF74@colorremedies.com>
	<20131014092807.6917958c@opensuse.site>
	<3D77CF50-285F-42C2-9325-47AC5ACF5FDC@colorremedies.com>
	<525C4615.5080803@gmail.com>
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
X-List-Received-Date: Mon, 14 Oct 2013 20:20:32 -0000


On Oct 14, 2013, at 1:29 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

>> So it seems that GRUB is using relative pathnames to the default =
subvolume.
> This is not intentional. When this part of code was written there was =
no
> set-default available at all so this couldn't be tested and I simply
> followed the specification. It told to take root_tree and
> root_dir_objectid from superblock then go to "default" directory. What
> of this needs to be changed? Just remove "default" and make it part of
> path? We would need to change grub-mkrelpath to match runtime =
behaviour.

Somehow the default subvolume needs to be ignored and always start from =
top level 5 subvolume for full pathnames, which is what GRUB already =
seems to try to use for prefix. I'll inquire and hopefully get someone =
more knowledgable to reply here.


> Is there a way to detect that mountinfo gives garbage and somehow get
> where the real root points?

I don't know. I've asked on linux-btrfs@. Instead of rebooting, I merely =
tried mounting without options after changing the default subvolume to a =
nested subvolume (one attempt subvolume in a subvolume, another a =
subvolume in a directory): in both cases /proc/self/mountinfo reports / =
as the root, not the full path or ID of the subvolume actually mounted.

Somehow it seems like the mountinfo root field should return a block =
device and full path to the mounted subvolume or its ID. Currently it =
seems like a problem.


Chris Murphy=

