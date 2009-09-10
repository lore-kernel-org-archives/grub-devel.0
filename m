Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mlp9k-0001ta-Tp
	for mharc-grub-devel@gnu.org; Thu, 10 Sep 2009 15:18:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mlp9i-0001rL-Dk
	for grub-devel@gnu.org; Thu, 10 Sep 2009 15:18:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mlp9d-0001mo-Il
	for grub-devel@gnu.org; Thu, 10 Sep 2009 15:18:05 -0400
Received: from [199.232.76.173] (port=58709 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mlp9d-0001md-EJ
	for grub-devel@gnu.org; Thu, 10 Sep 2009 15:18:01 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45783 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mlp9c-0002Qf-Qg
	for grub-devel@gnu.org; Thu, 10 Sep 2009 15:18:01 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Mlp9W-00073X-TX; Thu, 10 Sep 2009 21:17:55 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Mlp9W-0004z4-0W; Thu, 10 Sep 2009 21:17:54 +0200
Date: Thu, 10 Sep 2009 21:17:54 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090910191754.GD18736@thorin>
References: <20090910163914.GB13423@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090910163914.GB13423@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Agostino Russo <agostino.russo@gmail.com>
Subject: Re: [PATCH] 64-bit file sizes in NTFS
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
X-List-Received-Date: Thu, 10 Sep 2009 19:18:06 -0000

On Thu, Sep 10, 2009 at 05:39:14PM +0100, Colin Watson wrote:
> Index: include/grub/ntfs.h
> ===================================================================
> --- include/grub/ntfs.h	(revision 2584)
> +++ include/grub/ntfs.h	(working copy)
> @@ -133,7 +133,7 @@ struct grub_fshelp_node
>  {
>    struct grub_ntfs_data *data;
>    char *buf;
> -  grub_uint32_t size;
> +  grub_uint64_t size;
>    grub_uint32_t ino;
>    int inode_read;
>    struct grub_ntfs_attr attr;

Would this change offsets in subsequent struct fields?  (I notice it's not
packed, but I always forget the alignment rules...)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


