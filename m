Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KpS96-00082I-Ob
	for mharc-grub-devel@gnu.org; Mon, 13 Oct 2008 14:27:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KpS95-00081c-47
	for grub-devel@gnu.org; Mon, 13 Oct 2008 14:27:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KpS94-00081I-7g
	for grub-devel@gnu.org; Mon, 13 Oct 2008 14:27:54 -0400
Received: from [199.232.76.173] (port=40413 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KpS94-00081D-1t
	for grub-devel@gnu.org; Mon, 13 Oct 2008 14:27:54 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:55032 helo=kirsi1.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KpS93-0004hg-0R
	for grub-devel@gnu.org; Mon, 13 Oct 2008 14:27:53 -0400
Received: from [127.0.0.1] (84.248.105.254) by kirsi1.inet.fi (8.5.014)
	id 48DA2F890100EF37 for grub-devel@gnu.org;
	Mon, 13 Oct 2008 21:27:47 +0300
Message-ID: <48F39322.8060508@nic.fi>
Date: Mon, 13 Oct 2008 21:27:46 +0300
From: =?UTF-8?B?VmVzYSBKw6TDpHNrZWzDpGluZW4=?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.17 (Windows/20080914)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080831000157.0c548199@gamma.lan>	<48BAC517.4060002@nic.fi>	<48BD5F00.9090902@nic.fi>	<48E67DB3.8030408@nic.fi>
	<20081013100010.22d1dc54@gibibit.com>
In-Reply-To: <20081013100010.22d1dc54@gibibit.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: Quoted-Printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] GSoC #09 Bitmap scaling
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
X-List-Received-Date: Mon, 13 Oct 2008 18:27:55 -0000

Colin D Bennett wrote:
> On Fri, 03 Oct 2008 23:16:51 +0300
> Vesa J=C3=A4=C3=A4skel=C3=A4inen <chaac@nic.fi> wrote:
>> I have been thinking this a bit and I think best solution to bitmaps
>> is something like following.
>>
>> Two types of bitmap: easily accessible and optimized bitmaps for
>> hardware.
>>
>> Easily accessible are meant to be modified by user and provides slow
>> blitting performance. Basically we should only support two formats.
>> RGB888 and ARGB8888 (order can be different). This way we can make
>> easy code to modify bitmaps.
>>
>> When there is no need to modify bitmap anymore, one calls
>> grub_video_bitmap_optimize(bitmap, rendering_target) and then bitmap
>> is optimized to match reder_targets format.
>>
>> there would be two new helpers that gives access to bitmap data.
>> grub_video_bitmap_lock() and to release it grub_video_bitmap_unlock().
>> Lock will fail if bitmap is optimized.
>=20
> What is the effect of lock/unlock on an unoptimized bitmap?  Is it like
> a reference counting memory management scheme?

Idea is that if bitmap is still locked you cannot optimize it or you
cannot lock it again. And if bitmap is optimized you cannot get pointer
to modify it. Eg. Function call returns memory pointer.

>> I am wondering should we have grub_video_bitmap_unoptimize() to map
>> back to editable mode. But that might be more pain and promote bad
>> ways to do conversion.
>=20
> If some code needed to modify an optimized bitmap, we could just have
> that code keep the unoptimized version of the bitmap around for
> modification, and just re-optimize the bitmap after modifying it.  Of
> course it would only make sense to optimize bitmaps that will be
> blitted more than once.

And if bitmap is animated, there is no good reason to optimize it either.

>> Now bitmap loaders would be modified to return data in easily
>> accessible format so bitmaps can be modified and so on.
>>
>> Now to bitmap scaling. This can only be done for easily accessible
>> formats and could be something like this:
>>
>> +grub_err_t
>> +grub_video_bitmap_create_scaled (struct grub_video_bitmap **dst,
>> +                                 int dst_width, int dst_height,
>> +                                 struct grub_video_bitmap *src,
>> +                                 enum
>> +                                 grub_video_bitmap_scale_method
>> scale_method);
>>
>> Now in example static bitmaps would be optimized right away in order
>> to make their blitting fast. I do not know if we need special
>> handling for transparent bitmaps. May need some experimenting.
>=20
> I have been scaling bitmaps with alpha transparency and it works fine
> with the scaling code in the patch.  It's used for the menu frame, the
> selected item highlight, and entry icons, to name a few uses.

Well... For our use it should be sufficient. So lets use that.

>> Actual scalers would be hidden from API and can only be specified by
>> enum type.
>=20
> Ok; sounds good.
>=20
>> It could be a good idea to implement all scalers in same file. Unless
>> there is some weird scaler that needs thousands of lines of code.
>=20
> I'm fine with that.  (Though in general my preference is for short
> source files:  900+ line files become like a labyrinth of code, a
> maze of twisty passages all alike.)

True. But sometimes it is good idea to keep it in same place. I didn't
look at the files but I think it should not be too long. In example you
can hide those other methods with static specifier.

Thanks,
Vesa J=C3=A4=C3=A4skel=C3=A4inen


