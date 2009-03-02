Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LdzIP-0000AE-44
	for mharc-grub-devel@gnu.org; Sun, 01 Mar 2009 22:58:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LdzIN-00009Z-55
	for grub-devel@gnu.org; Sun, 01 Mar 2009 22:58:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LdzIL-000096-PT
	for grub-devel@gnu.org; Sun, 01 Mar 2009 22:58:22 -0500
Received: from [199.232.76.173] (port=48831 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LdzIL-000093-JY
	for grub-devel@gnu.org; Sun, 01 Mar 2009 22:58:21 -0500
Received: from ti-out-0910.google.com ([209.85.142.188]:31883)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1LdzIL-0007Sn-0j
	for grub-devel@gnu.org; Sun, 01 Mar 2009 22:58:21 -0500
Received: by ti-out-0910.google.com with SMTP id j3so2563387tid.10
	for <grub-devel@gnu.org>; Sun, 01 Mar 2009 19:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=rgejHIoUZI/gwaQk3QoFc8i1E1TqKbzAzXO5DRmQn8c=;
	b=Y45LRCsQj5pZJez8q16RxBWuLa1rvS1aR7fJO08Z1wOVl2zGknE7cGD4PnJqTKYO9s
	bUC17HNVI6Bh62jXIH7H7SjNkWIap9rCBG3ZxoGt+3egXahzM2O0WlD2ksuzW/wH7lqo
	s2usLKKmzfSxl+vTn65tckYnxgZe4+GCTyF04=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=lo48gfSOORslB+JYUbHcdOdQItjh7vNc2WZ1nDhWUfUFxK3oOWxOcP9Q9p/0nkc+rP
	tEeJiV3+SRNB5bO0zXRwuUnl7vZkIJnT2Qpm0XsknK8CxN8bRRlg3fTaecC4U6YjqSvP
	2iVH2+wrZlqZsncGJpjijee7CGZ93NNazBCRo=
MIME-Version: 1.0
Received: by 10.110.84.3 with SMTP id h3mr8050952tib.5.1235966298825; Sun, 01 
	Mar 2009 19:58:18 -0800 (PST)
In-Reply-To: <49AAFB5D.8060007@gmail.com>
References: <49AAB6E6.2080805@gmail.com>
	<ca0f59980903011113i2744f417ud5e805a835283c80@mail.gmail.com>
	<49AAFB5D.8060007@gmail.com>
Date: Mon, 2 Mar 2009 11:58:18 +0800
Message-ID: <ca0f59980903011958m5b7b3fe5x69e48ae75c525490@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] FAT, UFS and mtime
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
X-List-Received-Date: Mon, 02 Mar 2009 03:58:23 -0000

On Mon, Mar 2, 2009 at 5:17 AM, phcoder <phcoder@gmail.com> wrote:
> Bean wrote:
>>
>> On Mon, Mar 2, 2009 at 12:25 AM, phcoder <phcoder@gmail.com> wrote:
>>>
>>> Hello all. It seems that gcc has trouble with -m32 when structure is
>>> passed
>>> as argument. So I replaced that part by a pointer. Also I made some
>>> improvements to ufs code to support solaris branch of ufs. I tested it
>>> also
>>> with freebsd and netbsd's branch and it works fine on it too.
>>> As my 3 FS patches: mtime, FAT and UFS are interdependent I submit a
>>> patch
>>> with all 3 features. If it's really necessary I can split them but it
>>> requires a lot of unnecessary work
>>
>> Hi,
>>
>> Please don't merge patch, it makes it harder to track down bugs later.
>>
> Actually these patches aren't merged. The problem is that my copyright
> assignment hasn't been signed by FSF yet so uncommited patches accumulate in
> my grub2 tree

Hi,

I suggest that you try some VCS that supports local commits, such as
bzr or git. This make it easier to manage your patches before it's
committed to upstream.

-- 
Bean


