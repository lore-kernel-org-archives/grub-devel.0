Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mmcwq-0002H4-N1
	for mharc-grub-devel@gnu.org; Sat, 12 Sep 2009 20:28:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mmcwn-0002Go-Ox
	for grub-devel@gnu.org; Sat, 12 Sep 2009 20:28:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mmcwi-0002GZ-BF
	for grub-devel@gnu.org; Sat, 12 Sep 2009 20:28:04 -0400
Received: from [199.232.76.173] (port=36268 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mmcwi-0002GW-6H
	for grub-devel@gnu.org; Sat, 12 Sep 2009 20:28:00 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:44105 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mmcwh-0002xI-SG
	for grub-devel@gnu.org; Sat, 12 Sep 2009 20:28:00 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mmcwe-00070y-Rv
	for grub-devel@gnu.org; Sun, 13 Sep 2009 02:27:57 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mmcwc-0005Sv-NG
	for grub-devel@gnu.org; Sun, 13 Sep 2009 02:27:54 +0200
Date: Sun, 13 Sep 2009 02:27:54 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090913002754.GA21002@thorin>
References: <66be81dd0909100521p4b9c113ctd3b7e8827dc3fde7@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <66be81dd0909100521p4b9c113ctd3b7e8827dc3fde7@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Fix 'acpi' command loading tables from disk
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
X-List-Received-Date: Sun, 13 Sep 2009 00:28:06 -0000

On Thu, Sep 10, 2009 at 02:21:14PM +0200, xose wrote:
> The 'acpi' command currently fails to add ACPI tables loaded from
> disk. The files are read and parsed correctly, but the tables are
> never actually added to the tables list.
> 
> The following patch fixes this bug:
> 
> 
> diff --git a/commands/acpi.c b/commands/acpi.c
> index d903d44..e7cb9e6 100644
> --- a/commands/acpi.c
> +++ b/commands/acpi.c
> @@ -681,6 +681,9 @@ grub_cmd_acpi (struct grub_extcmd *cmd,
>  	  table->size = size;
>  	  table->addr = buf;
>  	  playground_size += table->size;
> +
> +	  table->next = acpi_tables;
> +	  acpi_tables = table;
>  	}
>      }

According to Vladimir, this patch is fine.  Please, could you provide a
ChangeLog entry?  Then it can be committed.

Thanks

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


