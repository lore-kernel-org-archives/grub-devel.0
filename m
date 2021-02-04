Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l7lVN-0002TS-RU
	for mharc-grub-devel@gnu.org; Thu, 04 Feb 2021 15:45:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43588)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <didier@slint.fr>) id 1l7lVE-0002P8-Ku
 for grub-devel@gnu.org; Thu, 04 Feb 2021 15:45:26 -0500
Received: from darkstar.slint.fr ([172.105.89.79]:57312)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1l7lVB-0001CD-71
 for grub-devel@gnu.org; Thu, 04 Feb 2021 15:45:24 -0500
Received: from darkstar.example.slint
 (men75-h08-176-172-247-100.dsl.sta.abo.bbox.fr [176.172.247.100])
 by darkstar.slint.fr (Postfix) with ESMTPSA id F03A0BE2C7;
 Thu,  4 Feb 2021 20:44:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1612467849; bh=CP+lsX5d4Pc8djOjVXLXKdg26ZWzSsObOfmS5DJqLjA=;
 h=Subject:To:References:From:Cc:Date:In-Reply-To:From;
 b=tRxjS0t0BvxNe89i9eHnM2CSzL8yB7exwQwkoyTcxJJfRpaHH+G678CLrbbwaXSq7
 dTT1jqTuGlnCGIyhTerbK/MG54FMM0ov68SKPD8sSJ9OFEBY2i/NmzUnJ9x97xO7AT
 wwSm3fLQfwlTHzYKjnTFBOur2xDqG8IQZeR0iklG5b9gXDqZ7cJ61Wp5G/kB3IqqMp
 aV9CnVHHEf1gT5sCTvBN6aXfSimsS66B/3vH+VezzshSNfKYyp1wKwi7OmFbP/02c+
 xi6k4uK4gieCUW7qyIMttSAY8noDKrpiw/WmZIPsnfqqUoqc8YFfbK7gquGV7cZXWn
 S4v0Q7e61bXlw==
Subject: Re: How-to make grub play a sound when it asks a passphrase and/or in
 case of an issue.
To: grub-devel@gnu.org
References: <5870ccc7-16b7-8fa3-902c-abc5814a8a1a@slint.fr>
 <CABWgujadkzvwTs=LuSDi=TpgE=KTQC=4WJHu+iU18WvMY_K-6A@mail.gmail.com>
 <20210204152339.hrltn4f6jtvddbtf@csclub.uwaterloo.ca>
 <CAEaD8JNAUy0t9meZNA7GTov=t99CH1Rm9UdXTtPGg5Kpno5Bgg@mail.gmail.com>
From: Didier Spaier <didier@slint.fr>
Cc: Storm Dragon <storm_dragon@linux-a11y.org>,
 Samuel THIBAULT <samuel.thibault@ens-lyon.org>
Message-ID: <7eef9b3c-45d2-f22c-761b-d190d53b2fb7@slint.fr>
Date: Thu, 4 Feb 2021 21:45:15 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.12.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JNAUy0t9meZNA7GTov=t99CH1Rm9UdXTtPGg5Kpno5Bgg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.89.79; envelope-from=didier@slint.fr;
 helo=darkstar.slint.fr
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, NICE_REPLY_A=-0.182, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 04 Feb 2021 20:45:26 -0000

Hi, thanks both for responding.

Le 04/02/2021 à 17:39, Vladimir 'phcoder' Serbinenko a écrit :
> 
> чт, 4 февр. 2021 г., 16:25 Lennart Sorensen 
> <lsorense@csclub.uwaterloo.ca <mailto:lsorense@csclub.uwaterloo.ca>>:
> 
>     On Wed, Feb 03, 2021 at 10:54:28PM -0800, Hanson Char wrote:
>      > I don't know if Grub currently has any sound or accessibility
>     support.  How
>      > about having a config option to send some ASCII bell characters
>     "\x07" to
>      > the terminal upon the events that you described?  That would make
>     a sound,
>      > but far from being a "tune".  Would such a simple solution be
>     good enough?
> 
>     What terminal?  Might work for serial consoles but I suspect most people
>     are using VGA and grub has to implement that terminal itself and how to
>     play sound becomes very architecture specific.
> 
> GRUB has following ways to play a sound:
> * Sending \x7 to terminal. If you use serial or BIOS terminal it will 
> work. With GFX terminal it will result in a character instead. Other 
> terminals the answer varies
> * Using play command you can play any sound but it works only on i386-pc 
> and uses speaker/PIT. Many systems don't have speakers or they are not 
> connected to motherboards
> * Using morse terminal. Same limitations as play command
> * Spkmodem. It's not intended for end-user sounds

A bit more context for Slint and blind folks among its users:

* Only x86_64 Arch is supported, but if I could handle it I'd like to 
support
   also Arm for the Pi, ad Debian or Arch for instance?
* Grub is installed using the i386-pc and x86-64-efi targets. Our 
package also
   include x86-64-emu, which allows our users to preview the GRUB menu 
before
   booting after installation or after a change in grub.cfg. This comes 
handy
   especially for blind users, thanks for this feature by the way.
* We play a tune at boot using the play command both in EFI and Legacy 
modes.
* I have no statistics to sustain this claim but I assume that most 
blind users
   take choose a machine with a PC Speaker, allowing to hear this tune.
* Out of the box we have GRUB_TERMINAL_OUTPUT=console in 
/etc/default/GRUB. No
   fancy graphics (which also helps users with a low vision).

I understand that GRUB's scope is much wider in terms of targets and use 
cases
but permit me to speak on behalf of some of our users :-) I assume that the
bullets list above would not much differ for other accessible Linux
distributions, at least like Debian or Fedora, and maybe for other OS.

> There's no proper way to hook up sound to described events but there're 
> 2 workarounds:
> * Add \x7 to the messages, e.g. through using of .po/.mo translation
> * Use morse terminal.
> Proper implementation is a feature request

Please let me know if you need a more formal feature request using this 
list or
another channel and what it should include; in other words your requirements
for a request to be considered.

Thanks and best regards,
Didier

>     -- 
>     Len Sorensen
> 

