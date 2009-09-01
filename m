Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiVt3-0001LS-K2
	for mharc-grub-devel@gnu.org; Tue, 01 Sep 2009 12:07:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiVt2-0001Kb-3H
	for grub-devel@gnu.org; Tue, 01 Sep 2009 12:07:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MiVsx-0001H4-7r
	for grub-devel@gnu.org; Tue, 01 Sep 2009 12:07:11 -0400
Received: from [199.232.76.173] (port=38495 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MiVsx-0001Gr-2g
	for grub-devel@gnu.org; Tue, 01 Sep 2009 12:07:07 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:48742 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MiVsw-0002bW-G3
	for grub-devel@gnu.org; Tue, 01 Sep 2009 12:07:06 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MiVsu-0005bS-MC
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:07:04 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MiVsu-0007CZ-5e
	for grub-devel@gnu.org; Tue, 01 Sep 2009 18:07:04 +0200
Date: Tue, 1 Sep 2009 18:07:04 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090901160704.GB27042@thorin>
References: <d7ead6de0909010644v72251ee3j4d015dfad253d1bd@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0909010644v72251ee3j4d015dfad253d1bd@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Require at least gcc 4.2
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
X-List-Received-Date: Tue, 01 Sep 2009 16:07:12 -0000

On Tue, Sep 01, 2009 at 03:44:18PM +0200, Vladimir 'phcoder' Serbinenko wrote:
>  
> +AC_CACHE_CHECK([whether gcc is recent enough], grub_cv_cc_recent, [
> +  CFLAGS=
> +  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[
> +#if defined (__GNUC__) && (__GNUC__ < 4 || __GNUC_MINOR__ < 2)
> +#error Use at least GCC 4.2
> +#endif

This would fail with e.g. GCC 5.0.  Other than this, the patch is fine.

If Bean wants to add a configure option (e.g. like QEMU's --disable-gcc-check)
so that this requirement can be overriden, that's ok too.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


