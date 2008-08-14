Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KThCE-00006S-Vr
	for mharc-grub-devel@gnu.org; Thu, 14 Aug 2008 14:05:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KThCD-00004q-3d
	for grub-devel@gnu.org; Thu, 14 Aug 2008 14:05:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KThCB-0008W0-JP
	for grub-devel@gnu.org; Thu, 14 Aug 2008 14:05:12 -0400
Received: from [199.232.76.173] (port=35779 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KThCB-0008Vt-Fl
	for grub-devel@gnu.org; Thu, 14 Aug 2008 14:05:11 -0400
Received: from aybabtu.com ([69.60.117.155]:59225)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KThCA-0007Ry-TS
	for grub-devel@gnu.org; Thu, 14 Aug 2008 14:05:11 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KTh3w-0001Hk-Cw
	for grub-devel@gnu.org; Thu, 14 Aug 2008 19:56:41 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KThAv-0004kQ-RQ
	for grub-devel@gnu.org; Thu, 14 Aug 2008 20:03:53 +0200
Date: Thu, 14 Aug 2008 20:03:53 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080814180353.GC5614@thorin>
References: <20080808202337.3440.57502.reportbug@sylvester.jejik.com.jejik.com>
	<1218277583.9301.6.camel@fz.local> <489EEAC5.4080209@jejik.com>
	<1218471512.6939.19.camel@fz.local>
	<1218735245.8950.10.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1218735245.8950.10.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Grub2 cannot find LVM volume groups with a dash (-) in
	the name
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
X-List-Received-Date: Thu, 14 Aug 2008 18:05:13 -0000

On Thu, Aug 14, 2008 at 07:34:05PM +0200, Felix Zielcke wrote:
> 2008-08-14  Felix Zielcke  <fzielcke@z-51.de>
> 
>         * util/getroot.c: Include <config.h>.
>         (grub_util_get_grub_dev): Rewritten.

Please explain the actual changes (or what they're for).

>    switch (grub_util_get_dev_abstraction (os_dev))
>      {
> -    case GRUB_DEV_ABSTRACTION_LVM:
> -      grub_dev = xmalloc (strlen (os_dev) - 12 + 1);
> +      case GRUB_DEV_ABSTRACTION_LVM:

Try to ommit big indentation changes from the patch.  If you change something
that requires a big chunk of code to be reindented, I think it's better if you
leave that out for readability (and mention so if you like).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


