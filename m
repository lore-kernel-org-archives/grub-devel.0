Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hlhYI-0007zT-BW
	for mharc-grub-devel@gnu.org; Thu, 11 Jul 2019 18:28:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39244)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <didier@slint.fr>) id 1hlhYG-0007vW-7j
 for grub-devel@gnu.org; Thu, 11 Jul 2019 18:28:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <didier@slint.fr>) id 1hlhYF-0007G6-CP
 for grub-devel@gnu.org; Thu, 11 Jul 2019 18:28:32 -0400
Received: from white.o2switch.cloud ([109.234.163.91]:55304)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <didier@slint.fr>) id 1hlhYE-0006Yn-TZ
 for grub-devel@gnu.org; Thu, 11 Jul 2019 18:28:31 -0400
X-MailPropre-MailScanner-From: didier@slint.fr
X-MailPropre-MailScanner-SpamCheck: not spam, SpamAssassin (not cached,
 score=0.202, required 5, autolearn=disabled, DKIM_INVALID 0.10,
 DKIM_SIGNED 0.10, SPF_HELO_NONE 0.00, SPF_NONE 0.00)
X-MailPropre-MailScanner: Not scanned: please contact your Internet E-Mail
 Service Provider for details
X-MailPropre-MailScanner-ID: 4F616101590.A2FF2
X-MailPropre-MailScanner-Information: Please contact the ISP for more
 information
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=slint.fr;
 s=default; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Date:
 Message-ID:Subject:From:To:Sender:Reply-To:Cc:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=X6aOvhg7XFTGP7U/gbzwMY3bIO+oEkeRaI/sQ0uhJjs=; b=ENipFVXw+9neEbohtT+lmZtcyB
 mxxJVX3m7wBMW/QebzbPqNbqzaEhkl348eUa29y5mO4/WHwXXXG92r0hbfwWqfGCW/+VGtfUM/knX
 0UwMNYrKalG8fHUF/FkTEHvJmZFAd49URgGvk3UhHvCQ1kwSc/2jLosr5rJLR5aMfLjw=;
To: Grub-devel@gnu.org
From: Didier Spaier <didier@slint.fr>
Subject: Windows versions identification needs an update in osdect.cfg
Message-ID: <e43136bc-7d95-70d8-0dd8-47f0d4230887@slint.fr>
Date: Fri, 12 Jul 2019 00:27:45 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
 Thunderbird/60.7.2
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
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
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 109.234.163.91
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Jul 2019 22:28:33 -0000

Hello,

didier[/data/GitHub/grub]$ grep Windows docs/osdetect.cfg
	menuentry "Windows Vista bootmgr (on $device)" $device {
	menuentry "Windows NT/2000/XP loader (on $device)" $device {
	menuentry "Windows 98/ME (on $device)" $device {

Could this file be updated for Windows 7,8,8.1,10?

If this is a wrong list for such a request, where should I post it?

Best,

Didier

  

