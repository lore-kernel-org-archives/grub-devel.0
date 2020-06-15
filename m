Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jkopm-0007Z5-So
	for mharc-grub-devel@gnu.org; Mon, 15 Jun 2020 09:07:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42172)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <paravoid@debian.org>)
 id 1jklmJ-0003xJ-Ac
 for grub-devel@gnu.org; Mon, 15 Jun 2020 05:51:43 -0400
Received: from scrooge.tty.gr ([2001:648:2ffc:113:dcdb:eeff:fe5c:182b]:48600
 helo=mail.tty.gr)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <paravoid@debian.org>)
 id 1jklmG-00086l-BW
 for grub-devel@gnu.org; Mon, 15 Jun 2020 05:51:43 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tty.gr;
 s=scrooge; h=Content-Type:MIME-Version:Message-ID:Subject:To:From:Date:Sender
 :Reply-To:Cc:Content-Transfer-Encoding:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=HuEkfv9Df5HXs/LIiw7zOQ5XTAX4OVT0mOlgd96MsBQ=; b=arlOoc3gq9JI+E2/Zu8Kyb8AhX
 Sc9MxVrr2ie7gwq9k5u5Jelvbpvmzc2EtFfvJzehoPGcQYEyPCFmmdc30MkFQfDwNnx7kHAY5haJA
 NUTKV5yMVRTgNHag+aPbiGUBj9768ST1ksz2DhNxueyktnZsW0CA7dOFrKlC8ONbgpEY=;
Received: from [62.169.242.245] (helo=donald)
 by mail.tty.gr (envelope-from <paravoid@debian.org>)
 with esmtpsa (tls_cipher TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.92 (Debian GNU/Linux)) id 1jklm6-00008w-5S
 for grub-devel@gnu.org; Mon, 15 Jun 2020 12:51:30 +0300
Received: from paravoid by donald with local (Exim 4.92)
 (envelope-from <paravoid@debian.org>) id 1jklm5-0000p9-O0
 for grub-devel@gnu.org; Mon, 15 Jun 2020 12:51:29 +0300
Date: Mon, 15 Jun 2020 12:51:29 +0300
From: Faidon Liambotis <paravoid@debian.org>
To: grub-devel@gnu.org
Subject: Network stack status & bugs?
Message-ID: <20200615095128.GA2796@tty.gr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.10.1 (2018-07-13)
Received-SPF: none client-ip=2001:648:2ffc:113:dcdb:eeff:fe5c:182b;
 envelope-from=paravoid@debian.org; helo=mail.tty.gr
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/15 05:51:30
X-ACL-Warn: Detected OS   = ???
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, SPF_HELO_NONE=0.001, SPF_NONE=0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 15 Jun 2020 09:07:29 -0400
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
X-List-Received-Date: Mon, 15 Jun 2020 09:51:44 -0000

Hi all,

Around a year ago, in my attempts to use GRUB for PXE, I ran into quite
a few bugs with GRUB's TCP, DNS and HTTP stack that prevented me from
using GRUB for that purpose.

I tried my best to troubleshoot them and provide ways to reproduce them.
I posted my findings in Savannah:
  - https://savannah.gnu.org/bugs/?56391 TCP FSM bug(s)
  - https://savannah.gnu.org/bugs/?56390 Non-dual-stack aware DNS
  - https://savannah.gnu.org/bugs/?49531 HTTP Connection: close

I haven't seen any activity in these for over a year, but that does not
seem to be unusual for bugs reported to Savannah in general(?).

However, from what I can tell, this mailing list seems to be getting a
lot of activity and lots of progress being made (including recent e.g.
the recent UEFI IPv6 improvements, yay!). So, I'm giving this a go
instead in the hopes to surface those to the attention of more
knowledgeable folks :)

Thanks!
Faidon

