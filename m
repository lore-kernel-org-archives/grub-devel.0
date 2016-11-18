Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c7iAT-0004YU-QJ
	for mharc-grub-devel@gnu.org; Fri, 18 Nov 2016 07:21:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43693)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c7iAN-0004Xz-W0
	for grub-devel@gnu.org; Fri, 18 Nov 2016 07:21:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c7iAN-0005km-0r
	for grub-devel@gnu.org; Fri, 18 Nov 2016 07:21:15 -0500
Received: from mail-qk0-x244.google.com ([2607:f8b0:400d:c09::244]:34746)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c7iAM-0005kT-Pp
	for grub-devel@gnu.org; Fri, 18 Nov 2016 07:21:14 -0500
Received: by mail-qk0-x244.google.com with SMTP id 124so31650474qkh.1
	for <grub-devel@gnu.org>; Fri, 18 Nov 2016 04:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=rTvfsbsTCbfaFkKXBLiF/9lG0nnWkpdFR7g71tlBEDc=;
	b=kJsij7VSJRPad6zflcTFQBTJvAMvzLX4dByPUWTjfme4QyYxUWCoI1CZGol+8um5Nu
	TKYhSL6dWDIY4nXCbHAJ8QtMxfyS1By/hWsPgHdYUIl/Ail/Fqy1jrFGVoQZkca2dcQr
	ozj6fgZazIkb+u1MZo3EKq8OrGckvpBUDGT+FddQgV85GPNUh5ughd4itqphQYEShY4e
	H2vmPdg5RLzvk7SdehmeXcyHQbFvlhLcRZTM9xyVInUWh2JMPph3d0/qM5FZ5cAiQkCt
	/fnJ0C8ue2upwiWuJYc1dXr/9IWDQtxjikdp7pUkQ623fXbVkf5YufMzMSRmiQ6uAR7p
	wgng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=rTvfsbsTCbfaFkKXBLiF/9lG0nnWkpdFR7g71tlBEDc=;
	b=WhpczRG0KhqZbiRSZbQrIWuxViSk7NiHnsIrQWYL/Ts1hOkxgTngIe/S4WF1JitYKE
	3WZ1dJ0NgC0AB2pLpAkEw8ReHJ/48UTHH5Sk4vuqoNA55mv9GG4ta71iybHg7PugmgjJ
	zdPXbQ7w6C6LdA3sl+mxrUKkxYE9//osT5PbluPwtwEhopT6uC5rndq3EPrUkzXrN1RG
	9o31zwHu+Anf+kDN6ByOyrH60TyaPE6iiRtJXZomvuaTfI5lK1CQ1hOFtxWRUhUfC024
	oGgxENKUod33/EYWaRWRffgjMJCwCvPZ9YzYJBu9bfXJB7cbO7HvIOx61xNHU1WP9wUZ
	3Yiw==
X-Gm-Message-State: AKaTC00Dw6v0J+FGYh9ZtFhNQvAXSK48giZWQqedidpNVz3hyUfg1ufHBGA5gSIwDf92r45wthmAG8VB+Wahmg==
X-Received: by 10.55.12.19 with SMTP id 19mr10811144qkm.100.1479471673490;
	Fri, 18 Nov 2016 04:21:13 -0800 (PST)
MIME-Version: 1.0
Received: by 10.237.55.67 with HTTP; Fri, 18 Nov 2016 04:21:13 -0800 (PST)
In-Reply-To: <1479465398-23174-1-git-send-email-joonas.lahtinen@linux.intel.com>
References: <7b9507a2-8bd4-2da7-8a04-333377e42bec@gmail.com>
	<1479465398-23174-1-git-send-email-joonas.lahtinen@linux.intel.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Fri, 18 Nov 2016 15:21:13 +0300
Message-ID: <CAA91j0XpFGgx4JvKpOgmCzKXEN_rEr_QFeAZpnw5B3mwj+BAzg@mail.gmail.com>
Subject: Re: [PATCH v2] serial: Poll USB devices if usbX serial port is missing
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c09::244
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 18 Nov 2016 12:21:20 -0000

On Fri, Nov 18, 2016 at 1:36 PM, Joonas Lahtinen
<joonas.lahtinen@linux.intel.com> wrote:
> If usbX serial port is missing, try to poll USB devices. This makes them
> appear at least on Intel NUC devices DN2820FYKH and DCCP847DYE.
>
> This fixes cases where you try to configure usbX serial at the beginning
> of a script, like:
>
>   serial usb0 --speed=115200 --word=8 --parity=none --stop=1
>   terminal_output --append serial_usb0
>   terminal_input --append serial_usb0
>
> Without this patch the above would fail with:
>
>   serial port `usb0' isn't found
>
> Strangely, adding 'usb' command before the serial initialization
> made it work, and even moving the terminal_output and input command
> to be before. This is due to the terminal_output command detecting
> "serial_usb" and running USB polling if the output is missing. 'usb'
> command from usbtest module always polls USB devices.
>
 As it is the logical thing to configure the serial port before adding
> it as an output or input, this patch makes things works as expected.
> Most online resources mentioning GRUB and USB serial adapters also do
> mention the above order, so there must be quite many struggling with
> this problem on platforms where USB needs to be polled in order for
> the detection to happen.
>
> v2:
> - Use grub_term_poll_usb to avoid module dependency (Andrei)
>

Hmm ... note that terminal_input/terminal_output also auto-load
modules that handle serial ports. So this still will not be
equivalent, it will require user to manually pre-load USB. Did you
actually test this version of patch? Do you pre-load USB modules
somewhere?

The problem is, infrastructure to handle auto-load lists currently
belongs to normal mode, while serial may sensibly be used before
normal is loaded. Not sure what we can do here.

> Cc: Andrei Borzenkov <arvidjaar@gmail.com>
> Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
> ---
>  grub-core/term/serial.c | 22 +++++++++++++++++++++-
>  1 file changed, 21 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/term/serial.c b/grub-core/term/serial.c
> index db80b3b..1a009a9 100644
> --- a/grub-core/term/serial.c
> +++ b/grub-core/term/serial.c
> @@ -191,6 +191,7 @@ grub_cmd_serial (grub_extcmd_context_t ctxt, int argc, char **args)
>    struct grub_serial_port *port;
>    struct grub_serial_config config;
>    grub_err_t err;
> +  int again;
>
>    if (state[OPTION_UNIT].set)
>      {
> @@ -212,7 +213,26 @@ grub_cmd_serial (grub_extcmd_context_t ctxt, int argc, char **args)
>    if (!name)
>      name = "com0";
>
> -  port = grub_serial_find (name);
> +  again = 0;
> +  while(1)
> +    {
> +      port = grub_serial_find (name);
> +
> +      if (port || again)
> +       break;
> +
> +      if (grub_memcmp (name, "usb", sizeof ("usb") - 1) == 0
> +          && grub_term_poll_usb)
> +       {
> +         grub_term_poll_usb (1);
> +         again = 1;
> +       }
> +      else
> +       {
> +         break;
> +       }
> +    }
> +
>    if (!port)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT,
>                        N_("serial port `%s' isn't found"),
> --
> 2.7.4
>

