Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Klr57-0005DL-Bn
	for mharc-grub-devel@gnu.org; Fri, 03 Oct 2008 16:16:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Klr55-0005Cx-Mt
	for grub-devel@gnu.org; Fri, 03 Oct 2008 16:16:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Klr50-00056S-PN
	for grub-devel@gnu.org; Fri, 03 Oct 2008 16:16:55 -0400
Received: from [199.232.76.173] (port=44134 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Klr50-00056L-K2
	for grub-devel@gnu.org; Fri, 03 Oct 2008 16:16:50 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:56423 helo=jenni2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1Klr4z-00009K-2L
	for grub-devel@gnu.org; Fri, 03 Oct 2008 16:16:50 -0400
Received: from [127.0.0.1] (84.248.105.254) by jenni2.inet.fi (8.5.014)
	id 48DA2F0A0083B9BC for grub-devel@gnu.org;
	Fri, 3 Oct 2008 23:16:42 +0300
Message-ID: <48E67DB3.8030408@nic.fi>
Date: Fri, 03 Oct 2008 23:16:51 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.17 (Windows/20080914)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080831000157.0c548199@gamma.lan> <48BAC517.4060002@nic.fi>
	<48BD5F00.9090902@nic.fi>
In-Reply-To: <48BD5F00.9090902@nic.fi>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Fri, 03 Oct 2008 20:16:55 -0000

Vesa J=E4=E4skel=E4inen wrote:
> Vesa J=E4=E4skel=E4inen wrote:
>> It is really necessary that all generic graphical menu code like bitma=
p
>> scaler works always. Not just for some optimized formats as otherwise =
it
>> would render graphical menu unusable in some cases. It can be not so
>> pretty on low end systems, but it should at least work. That is the
>> reason there is map/unmap functions in video api.
>>
>> So there has to be first generic implementation and then you can use
>> optimized one if there exist one.
>=20
> Just thinking as this is operating in a bitmap, we could just make sure
> we use only couple of formats and let video driver dot the rest. That
> would simplify it a bit.

Hi,

Now that Colin is back in action I am reviving this thread :).

I have been thinking this a bit and I think best solution to bitmaps is
something like following.

Two types of bitmap: easily accessible and optimized bitmaps for hardware=
=2E

Easily accessible are meant to be modified by user and provides slow
blitting performance. Basically we should only support two formats.
RGB888 and ARGB8888 (order can be different). This way we can make easy
code to modify bitmaps.

When there is no need to modify bitmap anymore, one calls
grub_video_bitmap_optimize(bitmap, rendering_target) and then bitmap is
optimized to match reder_targets format.

there would be two new helpers that gives access to bitmap data.
grub_video_bitmap_lock() and to release it grub_video_bitmap_unlock().
Lock will fail if bitmap is optimized.

I am wondering should we have grub_video_bitmap_unoptimize() to map back
to editable mode. But that might be more pain and promote bad ways to do
conversion.

Now bitmap loaders would be modified to return data in easily accessible
format so bitmaps can be modified and so on.

Now to bitmap scaling. This can only be done for easily accessible
formats and could be something like this:

+grub_err_t
+grub_video_bitmap_create_scaled (struct grub_video_bitmap **dst,
+                                 int dst_width, int dst_height,
+                                 struct grub_video_bitmap *src,
+                                 enum
+                                 grub_video_bitmap_scale_method
scale_method);

Now in example static bitmaps would be optimized right away in order to
make their blitting fast. I do not know if we need special handling for
transparent bitmaps. May need some experimenting.

Actual scalers would be hidden from API and can only be specified by
enum type.

It could be a good idea to implement all scalers in same file. Unless
there is some weird scaler that needs thousands of lines of code.

Any opinions?

Thanks,
Vesa J=E4=E4skel=E4inen


