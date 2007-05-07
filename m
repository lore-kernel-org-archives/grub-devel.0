Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hl8eI-0007Y7-Cz
	for mharc-grub-devel@gnu.org; Mon, 07 May 2007 15:13:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hl8eF-0007Xl-JQ
	for grub-devel@gnu.org; Mon, 07 May 2007 15:13:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hl8eD-0007XZ-ST
	for grub-devel@gnu.org; Mon, 07 May 2007 15:13:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hl8eD-0007XW-LO
	for grub-devel@gnu.org; Mon, 07 May 2007 15:13:25 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1Hl8XC-0002FC-Se
	for grub-devel@gnu.org; Mon, 07 May 2007 15:06:11 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 96CB13D155F2C;
	Tue,  8 May 2007 01:06:22 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 5932F3D155F0E;
	Tue,  8 May 2007 01:06:22 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Mon, 7 May 2007 21:06:09 +0200
User-Agent: KMail/1.9.4
References: <20070505102143.GB27895@aragorn>
In-Reply-To: <20070505102143.GB27895@aragorn>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200705072106.09532.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.000000, version=0.17.2
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Cc: 390473-forwarded@bugs.debian.org, Luca Capello <luca@pca.it>,
	Robert Millan <rmh@aybabtu.com>
Subject: Re: grub.cfg parser doesn't fail gracefuly on syntax error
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
X-List-Received-Date: Mon, 07 May 2007 19:13:28 -0000

On Saturday 05 May 2007 12:21, Robert Millan wrote:
> As reported by Luca Capello in Debian BTS:
>
> The following grub.cfg menuentry has a syntax error.  However, grub won't
> display an error message and let you continue.  Instead, it will start an
> infin loop, rendering the machine unbootable:
>
>   menuentry "test" { $ }

Yes, I know this problem. Marco seems to have no time for now, so I will look 
at this problem in this weekend.

Thanks,
Okuji


