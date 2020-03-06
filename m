Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAGdh-0002TT-4P
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 12:19:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51760)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <lsorense@csclub.uwaterloo.ca>) id 1jAGda-0002Pj-Ey
 for grub-devel@gnu.org; Fri, 06 Mar 2020 12:19:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <lsorense@csclub.uwaterloo.ca>) id 1jAGdZ-0006KB-9N
 for grub-devel@gnu.org; Fri, 06 Mar 2020 12:19:50 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:44269)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1jAGdZ-0006Eb-4x
 for grub-devel@gnu.org; Fri, 06 Mar 2020 12:19:49 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id AB9A4461096; Fri,  6 Mar 2020 12:19:47 -0500 (EST)
Date: Fri, 6 Mar 2020 12:19:47 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 08/12] kern: Make grub_error() more verbose
Message-ID: <20200306171947.abocgj3o42xwsvnz@csclub.uwaterloo.ca>
References: <20200304115851.3474263-1-javierm@redhat.com>
 <20200304115851.3474263-9-javierm@redhat.com>
 <CAEaD8JMuMU1KU_jpsmB=OX46ZPEa+owXxmDDL+bfdwGQ_m4nZg@mail.gmail.com>
 <20200306114206.gb7e5d5v5mwejviz@tomti.i.net-space.pl>
 <CAEaD8JOV4heW-NU1L=PTm3ycad6nwUX8PLmEjWoYgYBTm4d1QA@mail.gmail.com>
 <20200306124349.hveii6rg7ygzl5gs@tomti.i.net-space.pl>
 <10c3d93a-ffd4-3cb0-07b3-776954c53d65@slint.fr>
 <CAEvUa7=j=ebm2GMaQDBOAmOEHzF5kfjO+G=4+=b1zwg22T5YEQ@mail.gmail.com>
 <a9724d2d-81af-3ee0-d710-c6fcfb4e33a2@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a9724d2d-81af-3ee0-d710-c6fcfb4e33a2@gmail.com>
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
X-List-Received-Date: Fri, 06 Mar 2020 17:19:53 -0000

On Fri, Mar 06, 2020 at 11:12:14AM -0600, Bruce Dubbs wrote:
> Just a terminology issue here.  Please don't call it a boot partition. It
> conflicts with those who mount /boot as a separate partition.  Please call
> it a grub partition.

Well the official name is "BIOS boot partition", so I can see why people
tend to call it a boot partition.

-- 
Len Sorensen

