Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hGU7c-0002oD-Uc
	for mharc-grub-devel@gnu.org; Tue, 16 Apr 2019 15:52:00 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41716)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <didier@slint.fr>) id 1hGU7Y-0002mA-IP
	for grub-devel@gnu.org; Tue, 16 Apr 2019 15:51:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <didier@slint.fr>) id 1hGU7V-0006fm-85
	for grub-devel@gnu.org; Tue, 16 Apr 2019 15:51:56 -0400
Received: from dun.o2switch.cloud ([109.234.163.29]:56746)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <didier@slint.fr>) id 1hGU7U-00063B-9p
	for grub-devel@gnu.org; Tue, 16 Apr 2019 15:51:53 -0400
X-MailPropre-MailScanner-From: didier@slint.fr
X-MailPropre-MailScanner-SpamScore: s
X-MailPropre-MailScanner-SpamCheck: not spam, SpamAssassin (cached,
	score=1.101, required 5, autolearn=disabled, DKIM_SIGNED 0.10,
	FSL_HELO_BARE_IP_2 1.00, URIBL_BLOCKED 0.00)
X-MailPropre-MailScanner: Not scanned: please contact your Internet E-Mail
	Service Provider for details
X-MailPropre-MailScanner-ID: EFE2067CFFAD.AAD96
X-MailPropre-MailScanner-Information: Message sortant - Serveurs o2switch
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=slint.fr;
	s=default;
	h=Content-Transfer-Encoding:Content-Type:In-Reply-To:MIME-Version
	:Date:Message-ID:From:References:Cc:To:Subject:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=6WWnhNYrqOqbTQagLDXVYJtv5WVSerRGMwOQFWwe8QE=;
	b=GklvmozzCceolcQ3xzqPvQb4OX
	MBjlBcbEadO08KNHD0wiAnbc+535lc4Gd3dCY1JHYCBW4diq1kiJem1nMHIHi+QsgXl2TL19ZJ+ev
	uOi8R8dcjDj2KujdySmU8pOBpYmU/9uJXkQV6zMbjQ8lCqSqzbNdW+ezaJ42O/8Gj73I=; 
Subject: Re: GRUB fails to load kernel on linux-sparc64
To: The development of GNU GRUB <grub-devel@gnu.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Eric Snowberg <eric.snowberg@oracle.com>
References: <b8c6749b-acec-d290-72aa-1996e0d0d200@physik.fu-berlin.de>
	<29D460D6-FD5B-43ED-928A-8225056DB640@oracle.com>
	<3f93dee9-dcf9-407e-2d45-110f4371786b@physik.fu-berlin.de>
From: Didier Spaier <didier@slint.fr>
Openpgp: preference=signencrypt
Message-ID: <16d73b14-4279-3ba6-99b8-cd811fe10a45@slint.fr>
Date: Tue, 16 Apr 2019 21:51:07 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <3f93dee9-dcf9-407e-2d45-110f4371786b@physik.fu-berlin.de>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - fox.o2switch.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - slint.fr
X-Get-Message-Sender-Via: fox.o2switch.net: authenticated_id: didier@slint.fr
X-Authenticated-Sender: fox.o2switch.net: didier@slint.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 109.234.163.29
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Apr 2019 19:51:57 -0000

On 16/04/2019 21:38, John Paul Adrian Glaubitz wrote:
> That would indeed explain the problem. However, Debian's GRUB version
> does support compressed kernels on sparc64. I wonder whether we have
> a local modification that makes this possible.

Which makes me ask this OT question:
with the release of GRUB 2.04, will Debian be able to get rid of the 136 patches currently applied in SID?

More generally will distributors be able get rid of the patches they apply?

Best,

Diider

