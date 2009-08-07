Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZNnU-0000sj-3a
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 07:39:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZNnN-0000oL-MU
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:39:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZNnH-0000kR-Am
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:39:35 -0400
Received: from [199.232.76.173] (port=41727 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZNnH-0000jj-3v
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:39:31 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:39814 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MZNnG-0005f4-9o
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:39:30 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNnE-0004cF-Ps
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:39:29 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNnE-0001tN-3t
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:39:28 +0200
Date: Fri, 7 Aug 2009 13:39:28 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090807113928.GM6695@thorin>
References: <1249551551.3663.7.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1249551551.3663.7.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] move functionality of font_path() directly to
	util/grub-mkconfig.in and prefer unicode.pf2 over ascii.pf2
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
X-List-Received-Date: Fri, 07 Aug 2009 11:39:40 -0000

On Thu, Aug 06, 2009 at 11:39:11AM +0200, Felix Zielcke wrote:
> +    for dir in ${pkgdatadir} /boot/grub /usr/share/grub ; do
> +      for basename in unicode unifont ascii; do
> +	path="${dir}/${basename}.pf2"
> +        if is_path_readable_by_grub ${path} > /dev/null ; then
> +	  GRUB_FONT_PATH=${path}
> +	else
> +	  continue
> +	fi
> +	if [ "${basename}" = "ascii"] ; then
> +	  # make sure all our children behave in conformance with ascii..
> +	  export LANG=C
> +	fi
> +	break 2
> +      done
> +    done
> +      if [ -z "${GRUB_FONT_PATH}" ] ; then
> +        # fallback to the native terminal for this platform
> +        unset GRUB_TERMINAL_OUTPUT
> +      fi
>      fi
>    ;;
> -esac
> -
> -# does our terminal support utf-8 ?
> -case ${GRUB_TERMINAL_OUTPUT} in
> -  gfxterm) ;;
>    *)
>      # make sure all our children behave in conformance with ascii..
>      export LANG=C
> -  ;;
>  esac

It seems that "export LANG=C" is issued twice?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


