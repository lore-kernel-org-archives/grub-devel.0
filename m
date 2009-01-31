Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LTN55-0008CA-Ts
	for mharc-grub-devel@gnu.org; Sat, 31 Jan 2009 16:08:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LTN54-00088O-30
	for grub-devel@gnu.org; Sat, 31 Jan 2009 16:08:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LTN52-00084t-8s
	for grub-devel@gnu.org; Sat, 31 Jan 2009 16:08:45 -0500
Received: from [199.232.76.173] (port=40699 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LTN52-00084c-5L
	for grub-devel@gnu.org; Sat, 31 Jan 2009 16:08:44 -0500
Received: from mta-out.inet.fi ([195.156.147.13]:36328 helo=kirsi2.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1LTN51-00068v-Cy
	for grub-devel@gnu.org; Sat, 31 Jan 2009 16:08:43 -0500
Received: from [192.168.1.102] (84.248.105.254) by kirsi2.inet.fi (8.5.014)
	id 48FC5B890478FE8F for grub-devel@gnu.org;
	Sat, 31 Jan 2009 23:08:41 +0200
Message-ID: <4984BDC7.60707@nic.fi>
Date: Sat, 31 Jan 2009 23:08:23 +0200
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.19 (Windows/20081209)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090131115743.34bb6762@gibibit.com>
In-Reply-To: <20090131115743.34bb6762@gibibit.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] 1/5 Multiple fallback entries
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
X-List-Received-Date: Sat, 31 Jan 2009 21:08:46 -0000

Colin D Bennett wrote:
> This patch adds support for multiple fallback entries in grub.cfg.
> 
> I'll prepare the ChangeLog entry when the patch is approved to be
> committed.
> 
> The patch is against GRUB trunk revision 1964.

What do you think if all text menu related would be moved to own file,
like menu_text.c or so ? I think it will cleanup code nicely...

> === modified file 'include/grub/normal.h'
> --- include/grub/normal.h	2009-01-31 09:15:43 +0000
> +++ include/grub/normal.h	2009-01-31 17:47:55 +0000
> @@ -98,10 +98,24 @@
>  
>  extern struct grub_menu_viewer grub_normal_terminal_menu_viewer;
>  
> +typedef struct grub_menu_execute_callback
> +{
> +  void (*notify_booting) (void *userdata, grub_menu_entry_t entry);
> +  void (*notify_fallback) (void *userdata, grub_menu_entry_t entry);
> +  void (*notify_failure) (void *userdata);

Usually pointer to userdata is last argument in list. Please use same
term for it as in grub_menu_execute_with_fallback (you are free to pick
new name if you see that it fits better).

> +} 
> +*grub_menu_execute_callback_t;
> +
>  void grub_enter_normal_mode (const char *config);
>  void grub_normal_execute (const char *config, int nested);
> +void grub_menu_execute_with_fallback (grub_menu_t menu,
> +                                      grub_menu_entry_t entry,
> +                                      grub_menu_execute_callback_t callback,
> +                                      void *callback_data);
>  void grub_menu_entry_run (grub_menu_entry_t entry);
>  void grub_menu_execute_entry(grub_menu_entry_t entry);
> +int grub_menu_get_timeout (void);
> +void grub_menu_set_timeout (int timeout);
>  void grub_cmdline_run (int nested);
>  int grub_cmdline_get (const char *prompt, char cmdline[], unsigned max_len,
>  		      int echo_char, int readline);
> 
> === modified file 'normal/menu.c'
> --- normal/menu.c	2009-01-31 09:15:43 +0000
> +++ normal/menu.c	2009-01-31 17:47:55 +0000
> @@ -244,8 +244,8 @@
>  
>  /* Return the current timeout. If the variable "timeout" is not set or
>     invalid, return -1.  */
> -static int
> -get_timeout (void)
> +int
> +grub_menu_get_timeout (void)
>  {
>    char *val;
>    int timeout;
> @@ -272,8 +272,8 @@
>  }
>  
>  /* Set current timeout in the variable "timeout".  */
> -static void
> -set_timeout (int timeout)
> +void
> +grub_menu_set_timeout (int timeout)
>  {
>    /* Ignore TIMEOUT if it is zero, because it will be unset really soon.  */
>    if (timeout > 0)
> @@ -311,6 +311,44 @@
>    return entry;
>  }
>  
> +/* Get the first entry number from the variable NAME, which is a
> +   space-separated list of nonnegative integers.  The entry number which
> +   is returned is stripped from the value of NAME.  If no entry number can
> +   be found, returns -1.  */

We use term environment variable...

> +static int
> +get_and_remove_first_entry_number (const char *name)
> +{
> +  char *val;
> +  char *tail;
> +  int entry;
> +
> +  val = grub_env_get (name);
> +  if (! val)
> +    return -1;
> +
> +  grub_error_push ();
> +
> +  entry = (int) grub_strtoul (val, &tail, 0);

...

> +
> +/* Callbacks for grub_menu_execute_with_fallback() for the text menu.  */
> +

If you move these to new file, please replace this comment with new
comments for every function.

> +static void
> +notify_booting (void *userdata __attribute__((unused)),
> +		grub_menu_entry_t entry)
> +{
> +  grub_printf ("  Booting \'%s\'\n\n", entry->title);
> +}
> +
> +static void
> +notify_fallback (void *userdata __attribute__((unused)),
> +		 grub_menu_entry_t entry)
> +{
> +  grub_printf ("\n  Falling back to \'%s\'\n\n", entry->title);
> +  grub_millisleep (2000);

I think this delay should be generic part of the implementation and not
specific to text menu. Or alternatively it needs to be documented that
fallback callback function is supposed to wait for 2 secs...


