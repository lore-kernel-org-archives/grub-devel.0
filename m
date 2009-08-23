Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfAeh-0000yR-P8
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 06:50:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfAeg-0000wN-Ki
	for grub-devel@gnu.org; Sun, 23 Aug 2009 06:50:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfAeb-0000oY-6r
	for grub-devel@gnu.org; Sun, 23 Aug 2009 06:50:34 -0400
Received: from [199.232.76.173] (port=46135 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfAea-0000nu-MB
	for grub-devel@gnu.org; Sun, 23 Aug 2009 06:50:28 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:40161 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MfAeZ-0004Fi-Kt
	for grub-devel@gnu.org; Sun, 23 Aug 2009 06:50:27 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfAeX-0007Xp-Lm
	for grub-devel@gnu.org; Sun, 23 Aug 2009 12:50:25 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfAeX-0001ux-JE
	for grub-devel@gnu.org; Sun, 23 Aug 2009 12:50:25 +0200
Date: Sun, 23 Aug 2009 12:50:25 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090823105025.GH4130@thorin>
References: <20090822061012.27118.55715.stgit@ct.roinet.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090822061012.27118.55715.stgit@ct.roinet.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Clean up struct grub_module_header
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
X-List-Received-Date: Sun, 23 Aug 2009 10:50:35 -0000

On Sat, Aug 22, 2009 at 02:10:12AM -0400, Pavel Roskin wrote:
> +enum
> +{
> +  OBJ_TYPE_ELF,
> +  OBJ_TYPE_MEMDISK,
> +  OBJ_TYPE_CONFIG
> +};

Do we actually use OBJ_TYPE_CONFIG ?  I think it's there in the framework,
but we don't provide any means to use it.  Instead, grub-mkrescue puts grub.cfg
in the memdisk filesystem.

Does it even make sense to support this object type?  AFAICT the situation has
been like this for a long while and nobody complained.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


