Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IqauO-0000Jo-VL
	for mharc-grub-devel@gnu.org; Fri, 09 Nov 2007 15:56:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IqauN-0000Ja-Nt
	for grub-devel@gnu.org; Fri, 09 Nov 2007 15:56:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IqauL-0000JL-C5
	for grub-devel@gnu.org; Fri, 09 Nov 2007 15:56:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IqauL-0000JI-3O
	for grub-devel@gnu.org; Fri, 09 Nov 2007 15:56:53 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IqauK-0006e2-Tg
	for grub-devel@gnu.org; Fri, 09 Nov 2007 15:56:53 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IqauJ-0002TM-Do
	for grub-devel@gnu.org; Fri, 09 Nov 2007 21:56:51 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Iqau6-0006Dd-Ir
	for grub-devel@gnu.org; Fri, 09 Nov 2007 21:56:38 +0100
Date: Fri, 9 Nov 2007 21:56:38 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071109205638.GB23437@thorin>
References: <4720F3CA.7070804@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4720F3CA.7070804@t-online.de>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Add host open devicename check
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
X-List-Received-Date: Fri, 09 Nov 2007 20:56:55 -0000

On Thu, Oct 25, 2007 at 09:51:38PM +0200, Christian Franke wrote:
>  static grub_err_t
> -grub_host_open (const char *name __attribute((unused)), grub_disk_t disk)
> +grub_host_open (const char *name, grub_disk_t disk)
>  {
> +  if (grub_strcmp(name, "host"))
> +      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "not a host disk");
> +

I would test for (disk->id == GRUB_DISK_DEVICE_HOST_ID) instead.  Faster,
and also cleaner/simpler IMHO.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


