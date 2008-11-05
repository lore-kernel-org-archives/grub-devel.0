Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kxf5s-0005Jb-2r
	for mharc-grub-devel@gnu.org; Wed, 05 Nov 2008 04:54:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kxf5p-0005If-Ln
	for grub-devel@gnu.org; Wed, 05 Nov 2008 04:54:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kxf5o-0005IF-Gv
	for grub-devel@gnu.org; Wed, 05 Nov 2008 04:54:29 -0500
Received: from [199.232.76.173] (port=37782 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kxf5o-0005I7-0K
	for grub-devel@gnu.org; Wed, 05 Nov 2008 04:54:28 -0500
Received: from aybabtu.com ([69.60.117.155]:36570)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Kxf5n-00088X-NU
	for grub-devel@gnu.org; Wed, 05 Nov 2008 04:54:27 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1Kxew3-0002O1-GM; Wed, 05 Nov 2008 10:44:24 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1KxevZ-0003E2-4M; Wed, 05 Nov 2008 10:43:53 +0100
Date: Wed, 5 Nov 2008 10:43:53 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081105094353.GB12201@thorin>
References: <1224622323.31194.81.camel@localhost.localdomain>
	<1224784802.9254.56.camel@manoel-laptop>
	<1224788935.16720.38.camel@localhost.localdomain>
	<1224885201.7358.53.camel@manoel-laptop>
	<1225127982.4991.7.camel@dv>
	<1225814725.6767.20.camel@manoel-laptop>
	<1225815138.15410.19.camel@localhost.localdomain>
	<1225822685.6767.28.camel@manoel-laptop>
	<1225842506.2997.21.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1225842506.2997.21.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Manoel <mrabran@linux.vnet.ibm.com>,
	Carlos Roberto do Nascimento Costa <crncosta@linux.vnet.ibm.com>,
	Hollis Blanchard <hollisb@us.ibm.com>
Subject: Re: PPC64 mlongcall gcc flag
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
X-List-Received-Date: Wed, 05 Nov 2008 09:54:30 -0000

On Tue, Nov 04, 2008 at 06:48:26PM -0500, Pavel Roskin wrote:
> Index: configure.ac
> ===================================================================
> --- configure.ac	(revision 1893)
> +++ configure.ac	(working copy)
> @@ -291,6 +291,11 @@
>        TARGET_CFLAGS="$TARGET_CFLAGS -malign-jumps=1 -malign-loops=1 -malign-functions=1"
>      fi
>    fi
> +
> +  # Force long calls on PowerPC.
> +  if test "x$target_cpu" = xpowerpc; then
> +    TARGET_CFLAGS="$TARGET_CFLAGS -mlongcall"
> +  fi
>  fi

IIRC we had a case/esac stanza for $target_cpu already.  Shouldn't this be added
there instead?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


