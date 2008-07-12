Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KHgzX-0002TD-P1
	for mharc-grub-devel@gnu.org; Sat, 12 Jul 2008 11:26:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KHgzV-0002Qx-Gz
	for grub-devel@gnu.org; Sat, 12 Jul 2008 11:26:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KHgzU-0002Ph-06
	for grub-devel@gnu.org; Sat, 12 Jul 2008 11:26:29 -0400
Received: from [199.232.76.173] (port=56923 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KHgzT-0002Pe-Qk
	for grub-devel@gnu.org; Sat, 12 Jul 2008 11:26:27 -0400
Received: from ag-out-0708.google.com ([72.14.246.240]:63776)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KHgzT-0000V6-IN
	for grub-devel@gnu.org; Sat, 12 Jul 2008 11:26:27 -0400
Received: by ag-out-0708.google.com with SMTP id 31so4596871agc.10
	for <grub-devel@gnu.org>; Sat, 12 Jul 2008 08:26:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=bE9w9c0nrsMU24Amd8sVXTjcWVhBFhonRrPWISJ7xQc=;
	b=PnqdVWPPsJBJNq3vj2bo1e4d7IshBWiyNaTxQN4cR37W33JSzk7MQONs4QtrNKzeue
	iMo3EQs6bdYfmyl52et9ZjAAeFdHjqwjPqLA0NvrL11RH5ie3N3DXsicKOV54K8jPAe4
	YA+FL6EB39P5Mf7r+IoZEg5hkVIwqMYn9Owfk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=Fpm1MWoiccX8W6Z6AzM12bwRmQ8Koch5+Qm+nVxazqiEq8KEdbjrULMw8eACQuz35i
	zNyUgqdU/vqQyK/ONWrQVsWzyiWzUZUup8odDkeIodqB/KDIbNOclcg7u/a5E0kMzsF6
	wE6b0kGwWEJAUKQY0Nh1KDVSto8Sm0xacZBpA=
Received: by 10.110.68.4 with SMTP id q4mr7201571tia.41.1215876386046;
	Sat, 12 Jul 2008 08:26:26 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 12 Jul 2008 08:26:25 -0700 (PDT)
Message-ID: <ca0f59980807120826x59b20111sb5c126a922ab60f@mail.gmail.com>
Date: Sat, 12 Jul 2008 23:26:25 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980807120816j1cc3dfaewe18960abfa20091f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48623F1B.4090801@isaac.cedarswampstudios.org>
	<ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
	<486820D7.2030404@isaac.cedarswampstudios.org>
	<ca0f59980806292205r7e7a000bs35c014e866471d92@mail.gmail.com>
	<486FFD84.5000607@isaac.cedarswampstudios.org>
	<ca0f59980807052131s5ecaabb6ge04e1a0299d4fab0@mail.gmail.com>
	<487392C9.40208@isaac.cedarswampstudios.org>
	<ca0f59980807080931j158f133dpe08c964bf8e806d1@mail.gmail.com>
	<20080712144131.GE25455@thorin>
	<ca0f59980807120816j1cc3dfaewe18960abfa20091f@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Sat, 12 Jul 2008 15:26:29 -0000

On Sat, Jul 12, 2008 at 11:16 PM, Bean <bean123ch@gmail.com> wrote:
>> Can you be more specific?  I thought grub was completely agnostic about Linux
>> parameters.
>
> In the parameter passed to linux kernel, there are fields for video
> adapter information, for example, frame buffer address, line length,
> etc. Normally, we don't have to worry about it, but in the case of
> efi, we must fill it in, as kernel can't detect the information
> properly.

Hi,

BTW, it's the real mode part of Linux kernel that takes care of such
job. It gathers video information by querying vbe. But in efi, we skip
the real mode part and jump to protected mode directly, so we must
also provide kernel with similar information that would be setup by
the real mode part.

-- 
Bean


