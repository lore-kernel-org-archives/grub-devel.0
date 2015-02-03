Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIXt2-0006gS-72
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2015 02:27:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35632)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YIXsz-0006fz-F6
	for grub-devel@gnu.org; Tue, 03 Feb 2015 02:27:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YIXsx-00057J-Qr
	for grub-devel@gnu.org; Tue, 03 Feb 2015 02:27:01 -0500
Received: from mail-wi0-x22d.google.com ([2a00:1450:400c:c05::22d]:54378)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YIXsx-000571-Js
	for grub-devel@gnu.org; Tue, 03 Feb 2015 02:26:59 -0500
Received: by mail-wi0-f173.google.com with SMTP id r20so21996470wiv.0
	for <grub-devel@gnu.org>; Mon, 02 Feb 2015 23:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=BDczMedbGNWaf04cHvWY52bOCddJBoVT8mSgi28W/0I=;
	b=BuPuLYpDwiqDvwVLbGBVFGQdnHIH4D2wHVR5P0FqYWZUW21M3n4qV/9UBNHrJBdUme
	2kyOrdqC7zp0WvS928BJpiXQxqn4AKJhHpQRrk6fhwJbWrlbtTiXQqAWoX9i/mHLDBBp
	IbO4kcB+5TquzjybQPnERE1ABHGqHI7Fi+4Hz2pq3STtHkd/5Tr211tIY45XHGc2jKwe
	86SlMwIJz9IRTo+dZ3zUqk4xMkn5uJUa/yKNUU/1hDUjGcpnRu7Txoup2AtgO4HvlxsC
	yu5q417G8+TVRyT0GHYzY4Ucr8GbxYpe/xUyUIQukr3ht+rA6fTrwo29YfF239qRsR/r
	6ENw==
MIME-Version: 1.0
X-Received: by 10.180.160.144 with SMTP id xk16mr32632653wib.12.1422948418516; 
	Mon, 02 Feb 2015 23:26:58 -0800 (PST)
Received: by 10.194.153.132 with HTTP; Mon, 2 Feb 2015 23:26:58 -0800 (PST)
In-Reply-To: <CAN9vWD+3N73iaD6n2rYaEp-mWrKJkbxk2WJXz7MC-NXXLd9OCg@mail.gmail.com>
References: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
	<20150131114509.GN4278@bivouac.eciton.net>
	<CAN9vWDL5zrveK=VLGLSAOZTOgxwu6X7ZW97xnk7JNVCJpGbn9A@mail.gmail.com>
	<20150201105112.GO4278@bivouac.eciton.net>
	<CAN9vWDLET8ef2hUL01yeQ__CvpQWxJ-xvxL9uy=qbd-1hsJO0A@mail.gmail.com>
	<20150201123253.GP4278@bivouac.eciton.net>
	<CAN9vWD+3N73iaD6n2rYaEp-mWrKJkbxk2WJXz7MC-NXXLd9OCg@mail.gmail.com>
Date: Tue, 3 Feb 2015 08:26:58 +0100
Message-ID: <CAN9vWDKgz5p9xqK3q9+f=Yz4JuSg-6L0uw9dMrutkFUTjyW+Ng@mail.gmail.com>
Subject: Re: R_ARM(_THM)_MOVT_ABS(_NC) support
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22d
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 03 Feb 2015 07:27:02 -0000

I reverted his commits and compiled using O3 and it worked, but: I get
the same error on runtime:

relocation 0x2f is not implemented yet
Aborted. Press any key to exit.bdev_dec_ref:242: last ref,

So I guess the upstream GRUB is affected, too the error just happens at runtime.

On Sun, Feb 1, 2015 at 1:36 PM, Michael Zimmermann
<sigmaepsilon92@gmail.com> wrote:
> Oh sry, I totally forgot that I picked patches for mkimage.
> That's the point is where I started forking grub to add Ian's patches:
> https://github.com/grub4android/grub/commits/master?page=7
>
> On Sun, Feb 1, 2015 at 1:32 PM, Leif Lindholm <leif.lindholm@linaro.org> wrote:
>> On Sun, Feb 01, 2015 at 12:43:40PM +0100, Michael Zimmermann wrote:
>>> mkimage:
>>> grub-mkimage -c load.cfg -O arm-uboot -o uboot.img -d ./grub-core -T
>>> 0x89000000 m list of modules
>>
>> Ok, so that command line tells me you are not using a plain upstream
>> grub, but have added Ian Campbell's patches to relocate the image base
>> address at mkimage time:
>> http://lists.gnu.org/archive/html/grub-devel/2013-12/msg00421.html
>> (This would have been useful to mention up front.)
>>
>> Did you get this source code from somewhere, or have you applied it
>> yourself to a current version?
>>
>>> I add these cflags to get static tools(mkimage etc). If I remove it I
>>> get the same result.
>>
>> OK.
>>
>> /
>>     Leif
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel

