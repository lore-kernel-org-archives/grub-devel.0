Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jll5b-0006e3-W2
	for mharc-grub-devel@gnu.org; Tue, 15 Apr 2008 09:20:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jll5b-0006dZ-2o
	for grub-devel@gnu.org; Tue, 15 Apr 2008 09:20:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jll5Z-0006cr-7M
	for grub-devel@gnu.org; Tue, 15 Apr 2008 09:20:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jll5Z-0006cm-4T
	for grub-devel@gnu.org; Tue, 15 Apr 2008 09:20:45 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jll5Y-0002GF-Lh
	for grub-devel@gnu.org; Tue, 15 Apr 2008 09:20:44 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Jll5L-0004oV-AQ
	for grub-devel@gnu.org; Tue, 15 Apr 2008 15:20:31 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Jll51-0005jf-60
	for grub-devel@gnu.org; Tue, 15 Apr 2008 15:20:11 +0200
Date: Tue, 15 Apr 2008 15:20:11 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080415132011.GC21548@thorin>
References: <1208211768.3971.44.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1208211768.3971.44.camel@localhost.localdomain>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Extend the code to ignore junk files
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Apr 2008 13:20:47 -0000

On Tue, Apr 15, 2008 at 12:22:48AM +0200, Lubomir Kundrak wrote:
> --- grub-1.96.orig/util/update-grub_lib.in	2008-04-15 00:16:12.000000000 +0200
> +++ grub-1.96/util/update-grub_lib.in	2008-04-15 00:15:04.000000000 +0200
> @@ -115,6 +115,8 @@ grub_file_is_not_garbage ()
>    if test -f "$1" ; then
>      case "$1" in
>        *.dpkg-dist|*.dpkg-old|*.dpkg-tmp) return 1 ;; # debian dpkg
> +      *.rpmnew|*.rpmsave) return 1 ;; # Fedora rpm
> +      *.bak|*~|.*.swp) return 1 ;;    # backup and swap files from editors

This has the side-effect that Linux images whose name ends with ~ are excluded,
which is probably not that uncommon.  E.g. /boot/vmlinuz-2.6.24.foobar~

Is this really what we want?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


