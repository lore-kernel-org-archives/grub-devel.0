Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ip4ml-0002TV-U2
	for mharc-grub-devel@gnu.org; Mon, 05 Nov 2007 11:26:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ip4ml-0002TK-8t
	for grub-devel@gnu.org; Mon, 05 Nov 2007 11:26:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ip4mk-0002Sl-1y
	for grub-devel@gnu.org; Mon, 05 Nov 2007 11:26:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ip4mj-0002Sf-M2
	for grub-devel@gnu.org; Mon, 05 Nov 2007 11:26:45 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Ip4mj-0005uF-25
	for grub-devel@gnu.org; Mon, 05 Nov 2007 11:26:45 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Ip4mh-0007sx-IA
	for grub-devel@gnu.org; Mon, 05 Nov 2007 17:26:44 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Ip4mV-0005ph-Tv
	for grub-devel@gnu.org; Mon, 05 Nov 2007 17:26:31 +0100
Date: Mon, 5 Nov 2007 17:26:31 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20071105162631.GA22368@thorin>
References: <20071105151750.GA3401@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20071105151750.GA3401@thorin>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: PC partitions and big disks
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
X-List-Received-Date: Mon, 05 Nov 2007 16:26:47 -0000

On Mon, Nov 05, 2007 at 04:17:50PM +0100, Robert Millan wrote:
>  
>  void
> +grub_util_warn (const char *fmt, ...)
> +{
> +  va_list ap;
> +      
> +  fprintf (stderr, "%s: warning: ", progname);
> +  va_start (ap, fmt);
> +  vfprintf (stderr, fmt, ap);
> +  va_end (ap);
> +  fputc ('\n', stderr);
> +  fflush (stderr);
> +}
> +

Ah, this addition is because I needed a way to print a warning unconditionaly,
which we don't currently have (_error does that but aborts, _info only prints
in verbose mode).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


