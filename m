Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HbPsm-00068k-GQ
	for mharc-grub-devel@gnu.org; Tue, 10 Apr 2007 19:36:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HbPsl-000640-E0
	for grub-devel@gnu.org; Tue, 10 Apr 2007 19:36:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HbPsk-0005wn-0C
	for grub-devel@gnu.org; Tue, 10 Apr 2007 19:36:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HbPsj-0005wK-OG
	for grub-devel@gnu.org; Tue, 10 Apr 2007 19:36:13 -0400
Received: from an-out-0708.google.com ([209.85.132.240])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1HbPok-0003G1-74
	for grub-devel@gnu.org; Tue, 10 Apr 2007 19:32:06 -0400
Received: by an-out-0708.google.com with SMTP id b8so2110588ana
	for <grub-devel@gnu.org>; Tue, 10 Apr 2007 16:32:05 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=TBsov0WXLGLwkFlxx9LlvyarIDraTAALqpIalttl1BdsQ3GLxDtNMXLcNbNnYXxOpKSCH73vG35tYv188ctwm4akpovVAXvRoI/vhjEbHC3Olc870DQ+sjJeVxTpclrQANlWrYGx8RpYPZpIBc1n2GechXpzR+1VnEVKttZnHmM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Bux9+3Z0N1SEZ3zIWcqdD0w3gBSQeVPxbmprU4EdTlz3Tp+TRbjuJsHS+ijKwZ3ly/rcJFeVFPSUBme51obn8XCnRTc5X0L1v1S5pHWbimKYiCCyNhvjXs4xgGYR+yntar3sQfjYFVU86kIga+AAFY02dEVjXMwdIITlTgCA3yU=
Received: by 10.100.32.1 with SMTP id f1mr5382677anf.1176247925232;
	Tue, 10 Apr 2007 16:32:05 -0700 (PDT)
Received: by 10.100.43.5 with HTTP; Tue, 10 Apr 2007 16:32:05 -0700 (PDT)
Message-ID: <9f50a7a00704101632j53c62a5aqe8435451a99d4f14@mail.gmail.com>
Date: Tue, 10 Apr 2007 18:32:05 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <4607590C.3010907@iquis.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <e12e59640703230823l6719006blafc599e017b367e3@mail.gmail.com>
	<e12e59640703230846o3a948dcdk2b6f9bbdd4a9d82a@mail.gmail.com>
	<1174752747.602.18.camel@diesel> <4607590C.3010907@iquis.com>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: LVM as root device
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
X-List-Received-Date: Tue, 10 Apr 2007 23:36:15 -0000

This may be a bigger problem. Trying CVS, it apears that LVM as the
root device (where grub files are held ../boot is) does not currently
work. Looking more into it now.

On 3/26/07, Juan Pedro Paredes <juampe@iquis.com> wrote:
>
> grub2+LVM+XEN issues
>
> ----8<------------
> devel:/boot/grub# cat /boot/grub/device.map
> (hd0)   /dev/hda
> devel:/boot/grub# grub-probe --device-map=/boot/grub/device.map
> /boot/grub -t device
> /dev/dm-9
> devel:/boot/grub# grub-probe --device-map=/boot/grub/device.map
> /boot/grub -t drive
> cannot find a GRUB drive for /dev/dm-9.
> -----8<-----------
> must be (devel-devel-root)
>
> Into the code i see that
> grub_guess_root_device works well and have LVM related code
> in grub_util_biosdisk_get_grub_dev i dont see  LVM code
>
> Questions:
> LVM must use grub_util_biosdisk_get_grub_dev to determine the grub device?
> grub_util_biosdisk_get_grub_dev support LVM devices?
> someone can help me to fix this?  Jerome?
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


