Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mHtU7-0000dS-36
	for mharc-grub-devel@gnu.org; Sun, 22 Aug 2021 15:50:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40768)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <schierlm@gmx.de>) id 1mHtU3-0000d3-PC
 for grub-devel@gnu.org; Sun, 22 Aug 2021 15:50:19 -0400
Received: from mout.gmx.net ([212.227.15.18]:38135)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <schierlm@gmx.de>) id 1mHtU1-0005eg-QF
 for grub-devel@gnu.org; Sun, 22 Aug 2021 15:50:19 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1629661813;
 bh=zhtcPydpV/sQFzTlWXo+848EeIGmp2VNbKpu47YbABc=;
 h=X-UI-Sender-Class:References:From:Cc:To:Subject:Date;
 b=SDbE0I7Rsz+c7TCPjFLCaY+HMbXHx2evBGxNLIvB3ZRklQtalwbL+ukhbKIIstP57
 eNnKDEEcGPz84nVAj3yo0HaR3gdWPwu70tF+tzsZrz90rxrwypY/OxP/k8Y5aBXlfh
 Vhp4NCGW7LMhNYu3K+zGOiUOZyiemqHL1P16T+K8=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.178.23] ([79.195.93.93]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M6UZv-1mOmIm1d6H-006sgi; Sun, 22
 Aug 2021 21:50:13 +0200
References: 
From: Michael Schierl <schierlm@gmx.de>
Cc: cjwatson@debian.org
To: grub-devel@gnu.org
Subject: Re: [PATCH v2] i386-pc: build verifiers API as module
Message-ID: <34abca76-58c4-4da6-4f93-e1e43f480e61@gmx.de>
Date: Sun, 22 Aug 2021 21:50:11 +0200
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.13.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: de-DE
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:gQGgPLW/W/C7P/6WCEPfh+33IflO+Czru6jrT1Broi+/7lzi7Yq
 ninTFh1cp531sTIqSWi8oMi2X3wB5juz1I8YGUhbvrYJuNzdNu0kwYowfhFgD1bdndZUk56
 4dWpJl8kz7uAqgl6/RmluuOMFgplUEMlXr5uFkP/ibuoFSdD2QL90YfbGb7ffZeoaSxeqmU
 S5i396SeNXDmz31eSdYOA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:TcWgMdRCoSA=:5jQ3jhdjVe2VDH29IWJ09G
 khSru/vGU9Vr8aLlUuVyQkd/j/NqV9nw57c9NTdL0YiYxUvnfSSRRGijCVnmTRSY7WBTnZlaP
 9TkWZ9iXOa4E7BQj5BAgHeUx17WACMba0v5UuxSEh6iZMyuZ78HZw3a9NmZK2BuQeDDBPViyz
 LBXLt5FddB/QMFXajpzOz5aHwPTK2evzhog4bVyvmIltPHgok2ZXg+i4qUje7iUANkT65XNDl
 S5tcAcVgDv4bJGQBsZpGl1yiOcpTaa3ik/2/ON+EO7fJqU1CUQej7KLd/KfIcWxR2ZVvXEHtD
 YKypfV9IgthQ25Vwj1KKyjwCHkrUrjxrLewRPbdij5djMC96BbBjLPux2e/QE3dEyKVWgt+IG
 1TW9NJ2b26NaiyTbYeJfgT3Dp07ihkL/ADr33WGPdRVieOikd9xcc4outnpBanla5MLmb9RBY
 mDtIQN/qVvJ/fu/KbLn4/sNcTEzZkH+9x0cSo4aUUcvnm9lWLrjcClKPlcsZLJKHqHB8q7z3n
 wJHiCoaI5oD3D+DtsJg/N5Z2FDqBSkLCX5qCQspEVkzcyR1KXWD86sc5w6uv4HXBbtbcKQH/N
 rj/m99cp5ha2sQl3etVXM33X53flTKXe+eKCDAw4QtagTiclXVr2p8rGJTAuGJ8uwCs/wb6B/
 Dtfw0tF1jYyyHLvizJTvQ4JLYmmVuCqGvF//KU9FLXKq6Y1bhGigmg3xx+v2Q2xgG2UeFMvte
 rjbinMCKV0WKVZovQnVl/qCEeNSFOXU06EPFz+6oYBWhuHh3+EHJWwYg0aEkuhJzIYrOKOnA9
 8npdnzZC/hnyVTY1PAhT0TkPmvIDmJDjrhtEkvS0BioMjj8d8HbVaUiKQKctxPwdAvAJDKuM0
 vdLaFBLHWoyezFSj56AwGxi8xVRy3tERfGDqBBKYJtXij+C6/ipyiRTnOi+f3EIgQg8OJ5biw
 oS5mUdIWWL5gqnhCcmgMvRHPXX23JX8du7MmsvcNkM7r4DcW7+w8zq1JfhM2Y9TZlfV6/XlSw
 DF/95yT4pQp3mUlI+jczMT3B+aI5ztK2K/pJqQvfBeFGV/kj4p2KPq5YIqtFSUZowfafimddo
 QOHkOXmEPWG7754kQOUHTsOawp4N1oxhdqucMcg/crc7zz+YrwMpoKdCw==
Received-SPF: pass client-ip=212.227.15.18; envelope-from=schierlm@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Sun, 22 Aug 2021 19:50:20 -0000


Hello,


On Fri, 16 Apr 2021 22:23:39 +0100, Colin Watson wrote:
> I have on my to-do list an item to add something to the Debian release
> notes about this, since that's a way to reach less-engaged users who
> won't read the GRUB manual or mailing lists.  That will likely help to
> some extent, although I can't say how much.

Did anything like this happen for the Debian Bullseye release? I found
many interesting things in the release notes, but nothing about GRUB.

Also, updating some existing systems created emails about breaking
changes in some packages to the root user (I believe it is
apt-listchanges which is doing this) but nothing about GRUB either.
(Those systems either used a large MBR gap or a simple setup with only
ext4 and no LVM etc).

I also "just for fun" took the official Debian Installer ISO
(debian-11.0.0-i386-netinst.iso) and used it to install Debian Bullseye
into a new volume on an aleady existing LVM volume group (that is on a
part_msdos style partition that still uses a small MBR gap). The
installer did not complain, and proceeded to the point where it wanted
to install GRUB, but then stopped with a fatal error while executing
"grub install /dev/sda". Did not even show me the real error message.
Seems that core.img was 33 KB large and could therefore not be embedded
into the small MBR gap. To be honest, I am not sure whether this was
still possible with the GRUB version included in Buster.


Regards,


Michael

