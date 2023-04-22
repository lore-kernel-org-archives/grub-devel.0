Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pq5x2-00009A-Hs
	for mharc-grub-devel@gnu.org; Sat, 22 Apr 2023 01:38:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phil@pricom.com.au>)
 id 1pq5x0-000090-Q3
 for grub-devel@gnu.org; Sat, 22 Apr 2023 01:38:22 -0400
Received: from pricom.com.au ([14.202.193.218])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phil@pricom.com.au>)
 id 1pq5wy-0007WH-Or
 for grub-devel@gnu.org; Sat, 22 Apr 2023 01:38:22 -0400
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed;
 d=pricom.com.au; s=phr2; h=DKIM-Status:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Date:From:To:Subject:Reply-To:
 Mail-Reply-To:Message-ID; bh=hMwmmbLrWtU0HfbSDOFGwxkV5co=; b=Emv
 7thmDfQEmahiPJdQA3fIY7Jrds50m7qdRd8KwDkJMj35Hybxw8vMIKHeBpsE8Y3c
 KUgiL+IbjhvcSC8Ob+ul7wtdAr0MKO3TEJx6lSpHSQU/j/J8loQb9NKb2UR1199R
 u2iQGY4wfD3o2Ypj+6Gi/s1NKhprpFAJvD0ZHUgQn30BmiYK5Ct19pu0ElGel255
 0fpVKbwzuvFPvf3kyfstxK4a5UogEuhJa11k3Eoo8oc1av/9EGg0f2cqZWQYQZzQ
 7HWclYdcenibhDVL3Gi5wv0DUDAge26We31u4cBQxjmPaejwwWuY5BAw1qqjxFNb
 df1BkIF5OL4gpVFq+6Q==
Received: (indimail-mta 3371 invoked from 127.0.0.1 by host pricom.com.au by
 uid 555); Sat, 22 Apr 2023 15:37:56 +1000
DKIM-Status: no signatures
Received: from localhost (HELO pricom.com.au) (phr@::ffff:127.0.0.1)
 by 0 with ESMTPA; Sat, 22 Apr 2023 15:37:56 +1000
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Sat, 22 Apr 2023 15:37:45 +1000
From: Philip Rhoades <phil@pricom.com.au>
To: grub-devel@gnu.org
Subject: Installed Fedora 38 (sway) / grub2 on a new HD - boots OK but does
 not have a menuentry item in grub.cfg ?
Reply-To: phil@pricom.com.au
Mail-Reply-To: phil@pricom.com.au
Message-ID: <3f49b1f86fd89f25d7dcb26ac834c9c8@pricom.com.au>
X-Sender: phil@pricom.com.au
Received-SPF: pass client-ip=14.202.193.218; envelope-from=phil@pricom.com.au;
 helo=pricom.com.au
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 22 Apr 2023 05:38:23 -0000

People,

My Fedora WS has 4 drive bays and I access old boot and other HDs in 
bays 2-4.  I just did a clean install of Fedora Sway to /dev/sda - 
everything is fine and the system boots OK but I am confused:

- cat /etc/os-release

NAME="Fedora Linux"
VERSION="38 (Sway)"
.
PRETTY_NAME="Fedora Linux 38 (Sway)"
ANSI_COLOR="0;38;2;60;110;180"
.
VARIANT="Sway"
VARIANT_ID=sway

- The install picked up old Fedora boot setups which show up in 
/boot/grub2/grub.conf like this:

menuentry 'Fedora Linux 37 (KDE Plasma) (on /dev/sde3)' --class 
gnu-linux --class gnu --class os $menuentry_id_option 
'osprober-gnulinux-/boot/vmlinuz-6.0.7-301.fc37.x86_64--f6f43412-e6ed-4dff-808b-fe013691c3b6' 
{

- but why is there is not a line like this in /boot/grub2/grub.conf for 
Fedora 38 Sway?

I can see that the appropriate other Sway files are in the /boot tree so 
I am guessing that grub2 somehow knows the proper, default boot image - 
even though the default does not have a menuentry in grub.cfg?

A pointer to a link for info would be great . .

Thanks!

Phil.
-- 
Philip Rhoades

PO Box 896
Cowra  NSW  2794
Australia
E-mail:  phil@pricom.com.au

