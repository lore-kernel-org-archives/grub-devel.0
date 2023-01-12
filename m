Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFlP4-0005Ra-Gu
	for mharc-grub-devel@gnu.org; Wed, 11 Jan 2023 19:25:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1pFlP2-0005RL-7p
 for grub-devel@gnu.org; Wed, 11 Jan 2023 19:25:08 -0500
Received: from caffeine.csclub.uwaterloo.ca
 ([2620:101:f000:4901:c5c:0:caff:e12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1pFlP0-0007kr-DN
 for grub-devel@gnu.org; Wed, 11 Jan 2023 19:25:07 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id 159AD460A4B; Wed, 11 Jan 2023 19:25:03 -0500 (EST)
Date: Wed, 11 Jan 2023 19:25:03 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: 3rd gen Ipad to Boot Linux
Message-ID: <Y79TX8a6P8FvQsDr@csclub.uwaterloo.ca>
References: <CAJehEREK1fSTKteJ=SHOV2k_XUUzuL4OgGjYH_qUfQ0LOtusNA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJehEREK1fSTKteJ=SHOV2k_XUUzuL4OgGjYH_qUfQ0LOtusNA@mail.gmail.com>
From: Lennart Sorensen <lsorense@csclub.uwaterloo.ca>
Received-SPF: pass client-ip=2620:101:f000:4901:c5c:0:caff:e12e;
 envelope-from=lsorense@csclub.uwaterloo.ca; helo=caffeine.csclub.uwaterloo.ca
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 12 Jan 2023 00:25:08 -0000

On Wed, Jan 11, 2023 at 10:48:30AM -0800, Mr. Disorganized wrote:
> I am just curious if GNU GRUB has the ability to boot onto an Apple device
> like a 3rd gen Ipad to load Ubuntu or Kali. I just want to see if it is
> possible.

As far as I know, you need openiboot for those devices, assuming anything
supports them at all.

-- 
Len Sorensen

