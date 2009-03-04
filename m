Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lek89-00043e-7Z
	for mharc-grub-devel@gnu.org; Wed, 04 Mar 2009 00:58:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lek86-00043L-MM
	for grub-devel@gnu.org; Wed, 04 Mar 2009 00:58:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lek85-00042Y-CI
	for grub-devel@gnu.org; Wed, 04 Mar 2009 00:58:53 -0500
Received: from [199.232.76.173] (port=57232 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lek85-00042R-2w
	for grub-devel@gnu.org; Wed, 04 Mar 2009 00:58:53 -0500
Received: from ti-out-0910.google.com ([209.85.142.186]:2875)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Lek84-0006mi-Ii
	for grub-devel@gnu.org; Wed, 04 Mar 2009 00:58:52 -0500
Received: by ti-out-0910.google.com with SMTP id j3so3152620tid.10
	for <grub-devel@gnu.org>; Tue, 03 Mar 2009 21:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=TZP7uEyBDlCfQrheRsPVVKjyoAPQSI8IuDZj9GgCMlM=;
	b=Vc9Uz8B4L1Rhi1rDxW6lmzt3Q2mQG53MhMcBjRKT1ooKjkfLgD5dCW/+cv/4958Brf
	pWX99RoZkd23opl1FwyvDkz9OFJ2PetZC5f6nKFpIDQkpfDKdrmQZ01VBZ7nQ2wM5Tje
	Woyz2d43vqKHzicuR040qzWK9YoM2zT2KWeN8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=WWhFxsWljkQXVi4Y3y0Sw8rS6ITCa61eRNmTNO0MjuHTcS5udzHu/7cNTH9rLB+19F
	d4fWZ1TDd24f+bEyJpIB+Ck/xiKrZlOOCWFpnHc64M7CwVuWPqDYNH5PlZn7L31P37DW
	GPUziUAnFnaQe8eAV+YePKsABlJWvg7BJaagQ=
MIME-Version: 1.0
Received: by 10.110.8.5 with SMTP id 5mr421417tih.10.1236146330135; Tue, 03 
	Mar 2009 21:58:50 -0800 (PST)
In-Reply-To: <20090303.181524.199126354.davem@davemloft.net>
References: <20090303.181524.199126354.davem@davemloft.net>
Date: Wed, 4 Mar 2009 13:58:50 +0800
Message-ID: <ca0f59980903032158ie80d040uf8922dadca05cbef@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 4/7]: Don't try to use -mcmodel=large on sparc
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
X-List-Received-Date: Wed, 04 Mar 2009 05:58:55 -0000

On Wed, Mar 4, 2009 at 10:15 AM, David Miller <davem@davemloft.net> wrote:
>
> We don't have that code model, and such a code model is unnecessary
> on sparc64.

Hi,

Oh, thanks for pointing out. In fact, mcmodel=large is only needed in
x86_64-efi. I move the test to its own section, it would not interfere
with sparc64 now.

-- 
Bean


