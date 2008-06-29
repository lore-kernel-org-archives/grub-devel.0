Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KD18q-0007Yt-Fb
	for mharc-grub-devel@gnu.org; Sun, 29 Jun 2008 13:56:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KD18o-0007Yn-Km
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:56:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KD18o-0007YX-7r
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:56:46 -0400
Received: from [199.232.76.173] (port=45786 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KD18o-0007YU-1u
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:56:46 -0400
Received: from ag-out-0708.google.com ([72.14.246.249]:51216)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KD18n-0004wi-Jy
	for grub-devel@gnu.org; Sun, 29 Jun 2008 13:56:45 -0400
Received: by ag-out-0708.google.com with SMTP id 31so5368037agc.10
	for <grub-devel@gnu.org>; Sun, 29 Jun 2008 10:56:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=TJt1ch3b6ItWP244MTU14nO8y8y7dywCdfmbbToaSQg=;
	b=OIKxG07ZePLp90u3LLV7RTB31M9RC7kAwcWvOPegvn3FhR5XjVK0jB0wTg8Dh5wmR+
	B+nlJ5RPD+GZBU/JhjN07kuK0QapyWiaJf5Mxzoa8pN8aiYEkSB/mwrLIa74SM3C5k+y
	L0QtzABBYtiICXnx/oSKeuqllTZe57zelENiI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=sXy9UH5zmxbzMAUOLHErkCqXhcJUxZ0nYPfUz9mjRL5fKyOb97J0u+hJhuzOy4yOEA
	8f4NL2OwyXCN7GFpanpcS8HsG+GQpknh+Rm9SGj6avill9hnodov7O8Gy8y/Rr6orQ/k
	vIDHJyvdQOeSe6/Mn+sHhmK+ejoCtWXqhFRCc=
Received: by 10.110.109.19 with SMTP id h19mr3792861tic.58.1214762204256;
	Sun, 29 Jun 2008 10:56:44 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 29 Jun 2008 10:56:44 -0700 (PDT)
Message-ID: <ca0f59980806291056nb0b474el7ef3a67ca5d7fc53@mail.gmail.com>
Date: Mon, 30 Jun 2008 01:56:44 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080629173649.GA1982@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<20080626141354.GC7511@thorin>
	<ca0f59980806260834v4dc34415r87b93647229f002c@mail.gmail.com>
	<20080629112314.GB2347@thorin>
	<ca0f59980806290443l608efdefq2782f90d316e5daf@mail.gmail.com>
	<20080629173649.GA1982@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: macbook keyboard workaround (Re: [PATCH] Loading windows in
	macbook)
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
X-List-Received-Date: Sun, 29 Jun 2008 17:56:46 -0000

On Mon, Jun 30, 2008 at 1:36 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sun, Jun 29, 2008 at 07:43:13PM +0800, Bean wrote:
>> >
>> > Strange.. does it work for you if you chainload it from GRUB Legacy?
>>
>> Hi,
>>
>> But grub legacy should have the keyboard issue as well, is there a
>> patch for it ?
>
> In the debian version we have this patch:
>
>  http://svn.debian.org/viewsvn/pkg-grub/grub/trunk/debian/patches/intelmac.diff?rev=215&view=log

Hi,

Oh, that patch uses busy waiting, is it good ?

Anyway, I just try chainloading core.img from grub legacy, it's ok,
the keyboard doesn't hang.

-- 
Bean


