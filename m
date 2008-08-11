Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSYPS-0001r5-KT
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 10:30:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSYPQ-0001om-Uf
	for grub-devel@gnu.org; Mon, 11 Aug 2008 10:30:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSYPQ-0001nq-Bo
	for grub-devel@gnu.org; Mon, 11 Aug 2008 10:30:08 -0400
Received: from [199.232.76.173] (port=51424 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSYPQ-0001ne-8T
	for grub-devel@gnu.org; Mon, 11 Aug 2008 10:30:08 -0400
Received: from aybabtu.com ([69.60.117.155]:53803)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KSYPP-0002HP-Qv
	for grub-devel@gnu.org; Mon, 11 Aug 2008 10:30:08 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KSYHV-0006Fv-HX
	for grub-devel@gnu.org; Mon, 11 Aug 2008 16:21:58 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KSYOH-0004I7-0w
	for grub-devel@gnu.org; Mon, 11 Aug 2008 16:28:57 +0200
Date: Mon, 11 Aug 2008 16:28:57 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080811142856.GB15950@thorin>
References: <1218454936.4035.19.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1218454936.4035.19.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] just skip over invalid/unsupported RAID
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
X-List-Received-Date: Mon, 11 Aug 2008 14:30:09 -0000

On Mon, Aug 11, 2008 at 01:42:16PM +0200, Felix Zielcke wrote:
> GRUB shouldn't fail to rescue mode, if an unsupport RAID (in this case
> 6) is used on disks which GRUB doestn't even need to access.

I think the right solution for this would be to handle the errors in the
upper layer instead of removing them.

In this case, grub_raid_scan_device() is called from GRUB_MOD_INIT(raid),
which doesn't handle them, and then when they're handled the only option
is to abort normal mode.

GRUB_MOD_INIT(raid) could handle them just fine, with something like:

  grub_print_error ();
  grub_errno = GRUB_ERR_NONE;

if an error was found.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


