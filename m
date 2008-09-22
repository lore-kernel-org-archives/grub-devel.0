Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KhcPU-0001Xo-UE
	for mharc-grub-devel@gnu.org; Sun, 21 Sep 2008 23:48:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KhcPT-0001Xe-B3
	for grub-devel@gnu.org; Sun, 21 Sep 2008 23:48:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KhcPR-0001XL-SB
	for grub-devel@gnu.org; Sun, 21 Sep 2008 23:48:27 -0400
Received: from [199.232.76.173] (port=45377 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KhcPR-0001XI-Pe
	for grub-devel@gnu.org; Sun, 21 Sep 2008 23:48:25 -0400
Received: from wa-out-1112.google.com ([209.85.146.181]:8252)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KhcPR-0007e8-Kp
	for grub-devel@gnu.org; Sun, 21 Sep 2008 23:48:25 -0400
Received: by wa-out-1112.google.com with SMTP id m34so914543wag.10
	for <grub-devel@gnu.org>; Sun, 21 Sep 2008 20:48:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=CjUP7/E8PWmW9PW+aKVECe6E9iU3Fq5Ei0wEE58eOj4=;
	b=MogT6p+uoLwssG1DvS3QqXjGS0U7ib3jhQr/sPsgBGV0L821NyMSeg/Mo6e0PN/qVH
	cn+g7NwICi1WUf/JkMoCh2RdLtoq+pF3u1MjR5HzYS+2XpFCSHUW71HH/SbVastlvzvo
	vuVm4YH39PDoz1/5VadhnjYKhjy4Ff5N55tGM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=TKsU7C1r8jA6NRAkyy36E7JXCHSi/xllbum9OeD4vMNz2/9D8aIezM9E1DV9p9lK9H
	onVNyxyNrkmijxuW9DA06drPEu8YJyLUz02zFYXudewxxmADmGUkL47leeP7zm/8oibN
	x5En6GOoOudG8dz/IWxVUCzMqZeJ8msAlGxO4=
Received: by 10.115.78.1 with SMTP id f1mr3872107wal.150.1222055304516;
	Sun, 21 Sep 2008 20:48:24 -0700 (PDT)
Received: by 10.115.22.4 with HTTP; Sun, 21 Sep 2008 20:48:24 -0700 (PDT)
Message-ID: <ca0f59980809212048m807af93yeb875945d97a9a05@mail.gmail.com>
Date: Mon, 22 Sep 2008 11:48:24 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080908135638.GA22528@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980809010621m3bb6b624la210f917312098f5@mail.gmail.com>
	<20080908135638.GA22528@thorin>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] bug fix for ata.c and scsi.c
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
X-List-Received-Date: Mon, 22 Sep 2008 03:48:27 -0000

On Mon, Sep 8, 2008 at 9:56 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Sep 01, 2008 at 09:21:30PM +0800, Bean wrote:
>> Hi,
>>
>> 2008-09-01  Bean  <bean123ch@gmail.com>
>>
>>       * disk/ata.c (grub_apapi_open): Initialize devfnd, no need to set
>>       scsi->name and scsi->luns, as they will be set in grub_scsi_open.
>>
>>       * disk/scsi.c (grub_scsi_open): Don't call p->close (scsi) here when
>>       error occurs, as grub_disk_open will call grub_disk_close, which will
>>       call p->close (scsi).
>
> I tested this and it seems to work fine.  Will you check it in soon?

Hi,

Ok, committed.

-- 
Bean


