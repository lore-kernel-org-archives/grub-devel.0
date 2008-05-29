Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1nBo-0003xh-4z
	for mharc-grub-devel@gnu.org; Thu, 29 May 2008 14:49:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1nBm-0003xa-Fq
	for grub-devel@gnu.org; Thu, 29 May 2008 14:49:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1nBk-0003xG-UT
	for grub-devel@gnu.org; Thu, 29 May 2008 14:49:26 -0400
Received: from [199.232.76.173] (port=36404 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1nBk-0003xD-RF
	for grub-devel@gnu.org; Thu, 29 May 2008 14:49:24 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:58337)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K1nBk-0003aR-57
	for grub-devel@gnu.org; Thu, 29 May 2008 14:49:24 -0400
Received: by ti-out-0910.google.com with SMTP id u5so3525846tia.10
	for <grub-devel@gnu.org>; Thu, 29 May 2008 11:49:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=Gea53daUkROdwNeSLxfxzn5bK793tdAjnUwSKMf4KAY=;
	b=N2QfMlIeW+ztS4TNlmS93N9kIYlMfFw0Rgvn4W39DZvZBAYsf9CdznYztosPC01aby1eZHs5GWjQtiEb7rwQz+fqv/84q3iYWEsf30e9xmnHXsDoNYsNMMoZUnd2g4PHXRLb5OUYjHThlVjP6WEB2lt3pHLhauByDFNg+yfMzCk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=LCT6nFtJFuOoCXbFa6M48d6ETwJgJNyHbEBNvp2BQHRVnbQjWn7YinO+yqS2NsLdAosZ1oW/3K4joLBsW+hLNfPQ8Q3E0YJ4D57dEpLEg/fZaBJAxv4pQVCZBe7tlRhuEYYG5REGW71tJwXDl3Dk6jAQQ1BA2sr2PdOc7CZIowk=
Received: by 10.110.43.20 with SMTP id q20mr593517tiq.14.1212086962077;
	Thu, 29 May 2008 11:49:22 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 29 May 2008 11:49:22 -0700 (PDT)
Message-ID: <ca0f59980805291149t7239364eybee8103677bda839@mail.gmail.com>
Date: Fri, 30 May 2008 02:49:22 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080529181709.GA26058@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080529151336.GA6158@thorin>
	<ca0f59980805290950y3a44c921y3aadb9d2e2fd9c6d@mail.gmail.com>
	<20080529181709.GA26058@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] UUID support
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
X-List-Received-Date: Thu, 29 May 2008 18:49:26 -0000

On Fri, May 30, 2008 at 2:17 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Fri, May 30, 2008 at 12:50:42AM +0800, Bean wrote:
>>
>> BTW, I think we can embed the UUID of the root device in
>> core.img/grub.elf, so that when the traditional root device fails to
>> locate normal.mod, it uses the UUID to scan for root device.
>
> Good idea.  But I'd check for UUID first.  When you find a UUID match, it's
> much more reliable than a filename one.

Here are some thought about how to store it. We can reuse the space
occupied by prefix. Instead of one variable, we use zero-end strings
like:

path=/boot/grub \0 uuid=xxx-xxx-xxxx \0 \0

We can also add other variable, for example, debug and default. debug
is useful as it can show message before grub.cfg is loaded, and
default is used to control the default menu entry. Other variable
should be set in grub.cfg, as space is quite limited here.

path=/boot/grub \0 uuid=xxx-xxx-xxxx \0 debug=all \0 default=1 \0 \0

The space need to expand slightly, I guess something about 100 byte is
more than enough. The whole block is prefixed by a magic number and
block length, so that it's easy to locate by utility.

This also solve the savedefault issue, we can add a command like this:

save_env /path_to_core.img variable_name ..

It finds the magic number, and store the value of selected variable in
the embedded environment block.

-- 
Bean


