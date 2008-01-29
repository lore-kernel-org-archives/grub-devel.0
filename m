Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJqfd-0005jC-Mt
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 08:38:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJqfb-0005hd-LQ
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:38:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJqfZ-0005gH-U0
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:38:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJqfZ-0005g6-Nw
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:38:33 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJqfZ-0005El-L6
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:38:33 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJqfW-0001SV-Dm
	for grub-devel@gnu.org; Tue, 29 Jan 2008 14:38:32 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJqdq-000797-6k
	for grub-devel@gnu.org; Tue, 29 Jan 2008 14:36:46 +0100
Date: Tue, 29 Jan 2008 14:36:46 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080129133646.GA27435@thorin>
References: <20080128160905.GA2739@saphi> <20080128165504.GB9715@thorin>
	<20080129054931.GA12985@saphi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080129054931.GA12985@saphi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: IA64 port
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
X-List-Received-Date: Tue, 29 Jan 2008 13:38:35 -0000

On Tue, Jan 29, 2008 at 06:49:31AM +0100, Tristan Gingold wrote:
> Hi,
> 
> here is my new version of the patch.  I think all the comments have been
> addressed.
> (There are still // comments in the .S files I copied from glibc.  I suppose
> this is OK as the files come as-is from glibc).

Uhm looks like the patch is messed up somehow:

patch: **** malformed patch at line 1755: diff -ruNp -x '*~' -x CVS -x autom4te.cache -x '*.mk' -x configure grub2.orig/loader/ia64/efi/linux.c grub2/loader/ia64/efi/linux.c

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


