Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAGhe-0001HA-BR
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 12:24:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54201)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <lsorense@csclub.uwaterloo.ca>) id 1jAGhb-0001Cd-Mn
 for grub-devel@gnu.org; Fri, 06 Mar 2020 12:24:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <lsorense@csclub.uwaterloo.ca>) id 1jAGhW-0001ex-Rm
 for grub-devel@gnu.org; Fri, 06 Mar 2020 12:23:59 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:40727)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1jAGhV-0001Zl-9u
 for grub-devel@gnu.org; Fri, 06 Mar 2020 12:23:54 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id 469AE461096; Fri,  6 Mar 2020 12:23:52 -0500 (EST)
Date: Fri, 6 Mar 2020 12:23:52 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 08/12] kern: Make grub_error() more verbose
Message-ID: <20200306172352.l6h24jaebf2wy7qg@csclub.uwaterloo.ca>
References: <20200304115851.3474263-9-javierm@redhat.com>
 <CAEaD8JMuMU1KU_jpsmB=OX46ZPEa+owXxmDDL+bfdwGQ_m4nZg@mail.gmail.com>
 <20200306114206.gb7e5d5v5mwejviz@tomti.i.net-space.pl>
 <CAEaD8JOV4heW-NU1L=PTm3ycad6nwUX8PLmEjWoYgYBTm4d1QA@mail.gmail.com>
 <20200306124349.hveii6rg7ygzl5gs@tomti.i.net-space.pl>
 <10c3d93a-ffd4-3cb0-07b3-776954c53d65@slint.fr>
 <CAEaD8JOjGJoCODWzP4t_hWkd6048vZJmPYOg7KbfxbPXiqb4AQ@mail.gmail.com>
 <8e9fe552-1e47-f1f3-58b2-401abd77efec@slint.fr>
 <20200306163930.7nv4wzcd33squsci@csclub.uwaterloo.ca>
 <1703937a-9f3d-2230-7527-ba17bda35e7b@slint.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1703937a-9f3d-2230-7527-ba17bda35e7b@slint.fr>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 129.97.134.17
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
X-List-Received-Date: Fri, 06 Mar 2020 17:24:01 -0000

On Fri, Mar 06, 2020 at 06:10:58PM +0100, Didier Spaier wrote:
> My mistake, I should have written starting at 24 KiB as that is the
> start address of the first usable LBA if I read correctly the UEFI
> specification. Am I wrong?
> 
> Thanks for the heads-up.

I was wrong about 32KB, it is 32 sectors of 512 when that is the block
size plus the MBR and header sectors, so 34 sectors at 512b, and yes
with 4K blocks you hit 24k.  Not sure if bigger sector sizes are likely
to happen at some point.  Maybe 32 or 64KB would be a safer starting
point and being a power of 2, slightly more likely to hit a disk aligned
block size.

-- 
Len Sorensen

