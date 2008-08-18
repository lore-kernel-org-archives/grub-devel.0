Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KV2Qm-0003Eu-PI
	for mharc-grub-devel@gnu.org; Mon, 18 Aug 2008 06:57:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KV2Qk-0003Eo-U0
	for grub-devel@gnu.org; Mon, 18 Aug 2008 06:57:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KV2Qk-0003Ec-Gr
	for grub-devel@gnu.org; Mon, 18 Aug 2008 06:57:46 -0400
Received: from [199.232.76.173] (port=45862 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KV2Qk-0003EZ-BD
	for grub-devel@gnu.org; Mon, 18 Aug 2008 06:57:46 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:35914)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KV2Qj-0008EP-R7
	for grub-devel@gnu.org; Mon, 18 Aug 2008 06:57:46 -0400
Received: by ti-out-0910.google.com with SMTP id u5so920840tia.10
	for <grub-devel@gnu.org>; Mon, 18 Aug 2008 03:57:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=CTwT1QJabqMrCDFlBvhPdrIJHl5UiIfLyAspmKM9PXw=;
	b=rJj9eIHLsDDcTbA0OtqZUtl4YjegFP/hINHzUt60NUBxet0ZkRow0Ey5Rl5c/WZQMT
	k7xAU8+nNqH0pR2VzvKrOyJ2EWRJFCa80/5Q/FVdSeZX9gtm0BrlvL7aZ1Rx52VsL2jU
	6cSO+rHWBJRylWK+l/+vs9m7kZS475vDscJsY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=pI3q4pHzMfH58TDc7pu6cFmTpE+TJul05toMi+Bfu2LrKX1wwtoSkRLxs98UJaUzwU
	Qzdzn//jlZknPaEdSy8nR59sx8HQyJ0apE6HvdDXxhGEIoC5vr/Wivgu8RUR+rKfq0Gs
	MvXtx33ZFOsxq+yTYZKdLrKeSfpvtIK4Cw++0=
Received: by 10.110.14.12 with SMTP id 12mr5568373tin.31.1219057064223;
	Mon, 18 Aug 2008 03:57:44 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 18 Aug 2008 03:57:44 -0700 (PDT)
Message-ID: <ca0f59980808180357g5d76ea9dx70e31ed76b68679e@mail.gmail.com>
Date: Mon, 18 Aug 2008 18:57:44 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080817204201.GA1940@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080817203538.GA27181@thorin> <20080817204201.GA1940@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] cleanup in EFI Linux loader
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
X-List-Received-Date: Mon, 18 Aug 2008 10:57:47 -0000

On Mon, Aug 18, 2008 at 4:42 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Aug 17, 2008 at 10:35:38PM +0200, Robert Millan wrote:
>> -  grub_printf ("   [Linux-EFI, setup=0x%x, size=0x%x]\n",
>> +  grub_printf ("   [Linux, setup=0x%x, size=0x%x]\n",
>
> I looked at the other Linux loaders, and to be consistent this would have to
> be "Linux-bzImage" instead.  I propose using that then.

Hi,

I check it with my macbook, the linux loader is still working with this patch.

-- 
Bean


