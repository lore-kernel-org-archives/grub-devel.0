Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg6ZD-000724-0W
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 20:40:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg6ZA-00070i-Px
	for grub-devel@gnu.org; Tue, 25 Aug 2009 20:40:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg6Z6-0006xA-3D
	for grub-devel@gnu.org; Tue, 25 Aug 2009 20:40:44 -0400
Received: from [199.232.76.173] (port=59215 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg6Z5-0006wt-TB
	for grub-devel@gnu.org; Tue, 25 Aug 2009 20:40:39 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:50915 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mg6Z5-00011n-HU
	for grub-devel@gnu.org; Tue, 25 Aug 2009 20:40:39 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mg6Z3-0000lJ-G1
	for grub-devel@gnu.org; Wed, 26 Aug 2009 02:40:37 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mg6Z2-0006eb-TX
	for grub-devel@gnu.org; Wed, 26 Aug 2009 02:40:36 +0200
Date: Wed, 26 Aug 2009 02:40:36 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090826004036.GE25183@thorin>
References: <d7ead6de0908241348x53faa279kf2c4d9c51a13e35c@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908241348x53faa279kf2c4d9c51a13e35c@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Bitmap scale support.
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
X-List-Received-Date: Wed, 26 Aug 2009 00:40:45 -0000

On Mon, Aug 24, 2009 at 10:48:26PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> +  int dy;
> +  for (dy = 0; dy < dh; dy++)
> +    {
> +      int dx;
> +      for (dx = 0; dx < dw; dx++)
> +        {
> +          grub_uint8_t *dptr;
> +          grub_uint8_t *sptr;
> +          int sx;
> +          int sy;
> [...]
> +                  grub_uint8_t f0y = (256 - v) * f00 / 256 + v * f01 / 256;
> +                  grub_uint8_t f1y = (256 - v) * f10 / 256 + v * f11 / 256;

This kind of variable names make the code too cryptic.  Please could you use
more meaningful names?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


