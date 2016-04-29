Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1awFWi-0001Ju-1j
	for mharc-grub-devel@gnu.org; Fri, 29 Apr 2016 17:00:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35397)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1awFWa-00016k-BN
	for grub-devel@gnu.org; Fri, 29 Apr 2016 17:00:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1awFWP-0004zE-M2
	for grub-devel@gnu.org; Fri, 29 Apr 2016 17:00:27 -0400
Received: from eru.sfritsch.de ([188.40.99.202]:54687)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1awFWP-0004rv-Fr
	for grub-devel@gnu.org; Fri, 29 Apr 2016 17:00:21 -0400
Date: Fri, 29 Apr 2016 23:00:04 +0200 (CEST)
From: Stefan Fritsch <sf@sfritsch.de>
X-X-Sender: stf@eru.sfritsch.de
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: gzio/http problem
In-Reply-To: <5722DE58.6020008@gmail.com>
Message-ID: <alpine.DEB.2.11.1604292254240.1947@eru.sfritsch.de>
References: <E1avkKa-0008CV-FO@eru.sfritsch.de> <57224D3F.1080704@gmail.com>
	<alpine.DEB.2.11.1604282129550.23497@eru.sfritsch.de>
	<16066843.M6gESN7E00@k>
	<CAEaD8JNYjH1whOLxoqcU6hH2FM297KpQtREb3SE7kVZzk93KiA@mail.gmail.com>
	<5722DE58.6020008@gmail.com>
User-Agent: Alpine 2.11 (DEB 23 2013-08-11)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED; BOUNDARY="683461219-1911967501-1461963604=:1947"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 188.40.99.202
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
X-List-Received-Date: Fri, 29 Apr 2016 21:00:38 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--683461219-1911967501-1461963604=:1947
Content-Type: TEXT/PLAIN; charset=utf-8
Content-Transfer-Encoding: 8BIT

On Fri, 29 Apr 2016, Andrei Borzenkov wrote:

> 29.04.2016 00:54, Vladimir 'phcoder' Serbinenko пишет:
> > HTTP code should never return short reads. The whole subsystem relies on
> > never having short reads from any fs or network driver
> > 
> 
> HTTP code never returns short reads itself. But it sets EOF on socket in
> case something bad happens, and in this case we return currently
> received data to caller in net core.
> 
>       if (!net->eof)
>         {
>           try++;
>           grub_net_poll_cards (GRUB_NET_INTERVAL +
>                                (try * GRUB_NET_INTERVAL_ADDITION),
> &net->stall);
>         }
>       else
>         return total;
> 
> Disallowing short reads means also we should also disallow files with
> unknown size. I think that's unrealistic.

I think I have found the problem:

http_seek() creates a new connection but does not reset the eof flag. 
grub_net_fs_read_real() then does a short read because of the set eof 
flag.


This patch seems to fix the issue:

@@ -453,6 +461,7 @@ http_seek (struct grub_file *file, grub_off_t off)
     }
 
   file->device->net->stall = 0;
+  file->device->net->eof = 0;
   file->device->net->offset = off;
 
   data = grub_zalloc (sizeof (*data));


Though one could also argue that grub_net_seek_real() should reset the eof 
flag before calling file->device->net->protocol->seek().


Cheers,
Stefan
--683461219-1911967501-1461963604=:1947--

