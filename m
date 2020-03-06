Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAG0f-0007yi-3S
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 11:39:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53395)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <lsorense@csclub.uwaterloo.ca>) id 1jAG0c-0007xz-JW
 for grub-devel@gnu.org; Fri, 06 Mar 2020 11:39:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <lsorense@csclub.uwaterloo.ca>) id 1jAG0a-0002FS-DT
 for grub-devel@gnu.org; Fri, 06 Mar 2020 11:39:33 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:58803)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1jAG0a-0002Cl-9s
 for grub-devel@gnu.org; Fri, 06 Mar 2020 11:39:32 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id 261EF461096; Fri,  6 Mar 2020 11:39:31 -0500 (EST)
Date: Fri, 6 Mar 2020 11:39:31 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 08/12] kern: Make grub_error() more verbose
Message-ID: <20200306163930.7nv4wzcd33squsci@csclub.uwaterloo.ca>
References: <20200304115851.3474263-1-javierm@redhat.com>
 <20200304115851.3474263-9-javierm@redhat.com>
 <CAEaD8JMuMU1KU_jpsmB=OX46ZPEa+owXxmDDL+bfdwGQ_m4nZg@mail.gmail.com>
 <20200306114206.gb7e5d5v5mwejviz@tomti.i.net-space.pl>
 <CAEaD8JOV4heW-NU1L=PTm3ycad6nwUX8PLmEjWoYgYBTm4d1QA@mail.gmail.com>
 <20200306124349.hveii6rg7ygzl5gs@tomti.i.net-space.pl>
 <10c3d93a-ffd4-3cb0-07b3-776954c53d65@slint.fr>
 <CAEaD8JOjGJoCODWzP4t_hWkd6048vZJmPYOg7KbfxbPXiqb4AQ@mail.gmail.com>
 <8e9fe552-1e47-f1f3-58b2-401abd77efec@slint.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8e9fe552-1e47-f1f3-58b2-401abd77efec@slint.fr>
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
X-List-Received-Date: Fri, 06 Mar 2020 16:39:35 -0000

On Fri, Mar 06, 2020 at 05:30:23PM +0100, Didier Spaier wrote:
> That'd be just one less thing to care about for the Slint installer
> in case of  an 'automatic' installation, nothing major.
> 
> Do you confirm that a Bios Boot partition starting at 1 KiB
> and ending at 1 MiB won't overlap the GPT and is big enough?

It would absolutely overlap GPT since GPT usually starts at 512 bytes
and goes up to 32KB or so.

-- 
Len Sorensen

