Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VtmV3-0004Tt-5s
	for mharc-grub-devel@gnu.org; Thu, 19 Dec 2013 17:55:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58613)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VtmUv-0004Sv-BM
	for grub-devel@gnu.org; Thu, 19 Dec 2013 17:55:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VtmUp-0006Y0-4v
	for grub-devel@gnu.org; Thu, 19 Dec 2013 17:55:17 -0500
Received: from [50.115.112.57] (port=35195 helo=slmp-550-94.slc.westdc.net)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1VtmUo-0006PC-Uy
	for grub-devel@gnu.org; Thu, 19 Dec 2013 17:55:11 -0500
Received: from c-50-183-15-223.hsd1.co.comcast.net ([50.183.15.223]:60043
	helo=ming.hsd1.co.comcast.net)
	by slmp-550-94.slc.westdc.net with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.82) (envelope-from <lists@colorremedies.com>)
	id 1VtmUe-002kWm-3g
	for grub-devel@gnu.org; Thu, 19 Dec 2013 15:55:01 -0700
Content-Type: text/plain; charset=windows-1252
Mime-Version: 1.0 (Mac OS X Mail 6.6 \(1510\))
Subject: Re: [RFC] Allow separate boot block and core.img location?
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20131219163107.94130@gmx.com>
Date: Thu, 19 Dec 2013 15:54:58 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <C77CA5C2-D1E6-43B8-85B6-058BFDA07477@colorremedies.com>
References: <20131219163107.94130@gmx.com>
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
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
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
X-List-Received-Date: Thu, 19 Dec 2013 22:55:23 -0000


On Dec 19, 2013, at 9:31 AM, joe fresh <dzrdmwjx@gmx.com> wrote:
> The intent there was to install the boot block (boot.img) into the =
first sector of sda1, which is what my suggested workaround would have =
done as well.
> Also, if sda1 happens to be a fat or ntfs volume, this would need to =
be tweaked to ensure that the critical volume parameters are preserved.

You'd have to proscribe XFS from this, it doesn't have the space in the =
first sector that you require. I'm sure there are other examples.

> The assumption in both cases is that the user knows what they are =
doing=85

Given the reality, exhibits A, B, C, D, and so on, this seems like a =
seriously unwarranted assumption. Users want to do all kinds of crazy =
things while also not learning necessarily esoteric facts about booting. =
I think the ship has sailed quite a while ago that ordinary users can be =
expected to know what they're doing in this realm of computing. It's =
complicated enough that even individual experts have developed highly =
specialized knowledge that their peers don't have.

Chris Murphy=

