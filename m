Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LBfXB-0001mn-Vc
	for mharc-grub-devel@gnu.org; Sat, 13 Dec 2008 20:12:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LBfXA-0001lL-FC
	for grub-devel@gnu.org; Sat, 13 Dec 2008 20:12:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LBfX8-0001jm-QA
	for grub-devel@gnu.org; Sat, 13 Dec 2008 20:12:36 -0500
Received: from [199.232.76.173] (port=50190 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LBfX8-0001jf-L3
	for grub-devel@gnu.org; Sat, 13 Dec 2008 20:12:34 -0500
Received: from aybabtu.com ([69.60.117.155]:33263)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LBfX8-0004A1-Au
	for grub-devel@gnu.org; Sat, 13 Dec 2008 20:12:34 -0500
Received: from [192.168.10.10] (helo=printer)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LBfSa-00067o-TV
	for grub-devel@gnu.org; Sun, 14 Dec 2008 02:07:53 +0100
Received: from rmh by printer with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LBfWw-0006s5-4r
	for grub-devel@gnu.org; Sun, 14 Dec 2008 02:12:22 +0100
Date: Sun, 14 Dec 2008 02:12:22 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081214011222.GD25952@thorin>
References: <349559.99333.qm@web42107.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <349559.99333.qm@web42107.mail.mud.yahoo.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: stat for FreeBSD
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
X-List-Received-Date: Sun, 14 Dec 2008 01:12:36 -0000

On Tue, Dec 09, 2008 at 03:26:28PM -0800, Andrey Shuvikov wrote:
> Hello,
> 
> I tried to compile Grub2 under FreeBSD, it compiles but doesn't work (grub-setup). The problem seems to be in the stat() call, which is used to determine disk size. The call returns 0 for st_size, and grub-setup complains for "Read out of range". Is it a known issue? Is there a way to use Grub2 under FreeBSD?

Do you know how to obtain the disk size on FreeBSD ?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


