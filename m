Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nDngo-0003hJ-Ap
	for mharc-grub-devel@gnu.org; Sat, 29 Jan 2022 08:22:52 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45514)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1nDngJ-0003ee-Ck
 for grub-devel@gnu.org; Sat, 29 Jan 2022 08:22:29 -0500
Received: from mail-4317.proton.ch ([185.70.43.17]:47584)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1nDngC-0000Ug-MK
 for grub-devel@gnu.org; Sat, 29 Jan 2022 08:22:18 -0500
Date: Sat, 29 Jan 2022 13:22:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1643462526;
 bh=axsxipYWzuaaake3QtCstC6hsytFLHVEX5HPzft4UpM=;
 h=Date:To:From:Reply-To:Subject:Message-ID:In-Reply-To:References:
 From:To:Cc;
 b=JmrjiMrPY9EKM4tQE02HNggYIwWeBcOvpMbemb/l8YHRwRG3TofzOLyjnaRRJFdOT
 eLQXX5VRh/Ez+bX693Y6XT5fkIr8Wqy2jeOS4ii3u/E9QV+522/kk24ko5aB1tqWBD
 loMvuojBCuBHQ41bfWmhcLdObHfhB4VsD+DEVae3XqfGC9TZAOGqXCG7ySZb/0w/TS
 uvAGXpvlghz5ClHBCBiGg/3vLoW47B3aiupuoc9vZQtzvvu8jmvUSpz6IMRnXYiPeg
 2nH59/Li6/nH+PeJn69Xf2p/fDWr5jvhh55o2ObbBSifOn1brbBsfHON8zLnZr3y35
 AQUzSyTDloDHQ==
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Maxim Fomin <maxim@fomin.one>
Reply-To: Maxim Fomin <maxim@fomin.one>
Subject: search by partition type guid supported?
Message-ID: <-SyCad71bO6B_qsp9x9zu4Jp8Q53xZfbSYEVMy_7f7Z4Zj4iMujDXJruyNnr0MTi7yVfwnTG8E3YFzfP3xT8S5JPPyvXz9zi1_UG7OkYWTM=@fomin.one>
In-Reply-To: <CAJCQCtR+4STKn8kBJF5ur7KJ-xZch2vtggPNsLw0wXz10MKbJQ@mail.gmail.com>
References: <CAJCQCtR+4STKn8kBJF5ur7KJ-xZch2vtggPNsLw0wXz10MKbJQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.17; envelope-from=maxim@fomin.one;
 helo=mail-4317.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 29 Jan 2022 13:22:38 -0000

Hi,

It seems that grub 'search' command does not work with gpt partition type c=
odes. However search for partition *type* uuid (unlike unique partition uui=
d) can result in two or more devices in multiboot environment - this leaves=
 the question how to choose among them. Except this, I think adding support=
 for 'search' command is easy, but grub developers may not agree that this =
feature is usefull.

Best regards,
Maxim Fomin

