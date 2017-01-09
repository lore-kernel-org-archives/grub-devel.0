Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cQbzi-0004ut-8C
	for mharc-grub-devel@gnu.org; Mon, 09 Jan 2017 10:36:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33683)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1cQbzg-0004so-4W
	for grub-devel@gnu.org; Mon, 09 Jan 2017 10:36:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1cQbzc-00084F-6M
	for grub-devel@gnu.org; Mon, 09 Jan 2017 10:36:20 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:46848)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1cQbzc-00083g-1E
	for grub-devel@gnu.org; Mon, 09 Jan 2017 10:36:16 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id AFAFFC0267; Mon,  9 Jan 2017 10:36:13 -0500 (EST)
Date: Mon, 9 Jan 2017 10:36:13 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: sgi O2 supported?
Message-ID: <20170109153613.GN17365@csclub.uwaterloo.ca>
References: <20170107193419.GT1913@waldemar-brodkorb.de>
	<06ff07d2-1196-e404-804b-21e03df8cefa@gmail.com>
	<20170107201154.GU1913@waldemar-brodkorb.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170107201154.GU1913@waldemar-brodkorb.de>
User-Agent: Mutt/1.5.23 (2014-03-12)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 129.97.134.17
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Jan 2017 15:36:21 -0000

On Sat, Jan 07, 2017 at 09:11:54PM +0100, Waldemar Brodkorb wrote:
> Grub is cross-compiled for platform arc.
> Isn't arc the right choice? I thought ARC/ARCS is the prom 
> inside the SGI machine.
> 
> http://cgit.openadk.org/cgi/cgit/openadk.git/tree/package/grub/Makefile

Well mips-arc should be right, mipsel-arc would not be.

I have not tried grub (or linux) on my SGI since it has an unsupported
video board, so IRIX is all I get to play with on it.

-- 
Len Sorensen

