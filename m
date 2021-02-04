Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7gTz-0000KW-4o
	for mharc-grub-devel@gnu.org; Thu, 04 Feb 2021 10:23:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:46824)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1l7gTx-0000Gg-L5
 for grub-devel@gnu.org; Thu, 04 Feb 2021 10:23:45 -0500
Received: from caffeine.csclub.uwaterloo.ca
 ([2620:101:f000:4901:c5c:0:caff:e12e]:40681)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1l7gTu-0003AJ-KD
 for grub-devel@gnu.org; Thu, 04 Feb 2021 10:23:45 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id 3787F4613E5; Thu,  4 Feb 2021 10:23:40 -0500 (EST)
Date: Thu, 4 Feb 2021 10:23:40 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: How-to make grub play a sound when it asks a passphrase and/or
 in case of an issue.
Message-ID: <20210204152339.hrltn4f6jtvddbtf@csclub.uwaterloo.ca>
References: <5870ccc7-16b7-8fa3-902c-abc5814a8a1a@slint.fr>
 <CABWgujadkzvwTs=LuSDi=TpgE=KTQC=4WJHu+iU18WvMY_K-6A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CABWgujadkzvwTs=LuSDi=TpgE=KTQC=4WJHu+iU18WvMY_K-6A@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Received-SPF: pass client-ip=2620:101:f000:4901:c5c:0:caff:e12e;
 envelope-from=lsorense@csclub.uwaterloo.ca; helo=caffeine.csclub.uwaterloo.ca
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 04 Feb 2021 15:23:45 -0000

On Wed, Feb 03, 2021 at 10:54:28PM -0800, Hanson Char wrote:
> I don't know if Grub currently has any sound or accessibility support.  How
> about having a config option to send some ASCII bell characters "\x07" to
> the terminal upon the events that you described?  That would make a sound,
> but far from being a "tune".  Would such a simple solution be good enough?

What terminal?  Might work for serial consoles but I suspect most people
are using VGA and grub has to implement that terminal itself and how to
play sound becomes very architecture specific.

-- 
Len Sorensen

