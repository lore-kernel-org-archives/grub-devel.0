Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IIO0b-00073E-HX
	for mharc-grub-devel@gnu.org; Tue, 07 Aug 2007 08:17:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IIO0Z-000734-Se
	for grub-devel@gnu.org; Tue, 07 Aug 2007 08:17:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IIO0V-00072O-6b
	for grub-devel@gnu.org; Tue, 07 Aug 2007 08:17:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IIO0U-000728-Vh
	for grub-devel@gnu.org; Tue, 07 Aug 2007 08:17:51 -0400
Received: from nz-out-0506.google.com ([64.233.162.237])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <julien.ranc@gmail.com>) id 1IIO0R-0000xP-5p
	for grub-devel@gnu.org; Tue, 07 Aug 2007 08:17:49 -0400
Received: by nz-out-0506.google.com with SMTP id f1so559026nzc
	for <grub-devel@gnu.org>; Tue, 07 Aug 2007 05:17:17 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=aXHtiSvjHMQC0qmwt4lCw9VDupaev8CrGjlKv3skrfrrZ4VCELp4ZAj5iWffsOe3Kcee1/8w6S71cJ45b2DfHQmEVopKcQhEg+6jF3jCiETb+sMvcNKYtNsUakyrFzNGzVysCc6N4iFUmdSHVEul40wKL69V2TtO+nGDzX6XDXk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=U8tWP5xFwXpVqWphCwWKxRVoTg1lOzjvvH30urKRaS1TcrRqzXYHJpgzrgEvX9kruFmVv+NGLvr3cKbfG2R1+LzIkelCvQtRfxtrft9d6vNNd741Ak1KZHhBuqlTNTObfn5TXtjxVvii22csGOvPqI+dGg7ckP+mUa4lI9684io=
Received: by 10.142.185.13 with SMTP id i13mr299634wff.1186489036800;
	Tue, 07 Aug 2007 05:17:16 -0700 (PDT)
Received: by 10.143.6.11 with HTTP; Tue, 7 Aug 2007 05:17:16 -0700 (PDT)
Message-ID: <ed88bdf20708070517u650a596ldd3bc87859684194@mail.gmail.com>
Date: Tue, 7 Aug 2007 14:17:16 +0200
From: "Julien Ranc" <julien.ranc@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <877io7fyag.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_136614_3897046.1186489036758"
References: <46B6193D.4010403@gmail.com> <877io7fyag.fsf@xs4all.nl>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] password command implementation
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
X-List-Received-Date: Tue, 07 Aug 2007 12:17:56 -0000

------=_Part_136614_3897046.1186489036758
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

First of all, thanks for reviewing my code.

I'll try to make a grouped response for most of your points :

 - code formatting will be updated to GCS and with your comments
 - md5.c/h comes from Grub Legacy, just a bit adapted to use Grub2 memory
functions (malloc, memset, endianness). Therefore, code works correctly, or
at least in a coherent way with respect to Grub Legacy. I can try to make
the code clearer if needed... Other code is made from scratch.
 - limit to password of 64 chars is to have a max buffer size when asking
for the password. It could be greater if required. But will someone really
use >64chars plain text password ?
 - plain text passwords are indeed very insecure, but I kept them, as it was
possible in Grub legacy. Should I remove them ?
 - dependency between normal.mod and password: if I put the
grub_register_command in password.c, then password.mod depends on normal.mod,
but normal.mod also depends on password.mod for password checks in menu.c...
I did not find a way to work around this. I am however convinced this would
be better. The idea of callbacks seems nice... to be further investigated.

I'll first reformat this code and clean it according to these remarks (and
others if more come), and submit a new updated patch, along with the "lock"
command that I have now implemented.

2007/8/7, Marco Gerards <mgerards@xs4all.nl>:
>
> Julien RANC <julien.ranc@gmail.com> writes:
>
> Hi,
>
> > Here is my first patch for Grub2, so I hope it won't be too bad, and
> > by advance, all my apologies for the probable errors ;-) So, please,
> > comment gently...
>
> I'll try... :-)
>
> > These 2 patch add support for the 'password' command, with the syntax
> > I proposed in my mail from August 1st.
>
> :-)
>
> > Just a few remarks:
> > 1. if you use several 'password' commands in the grub.cfg, only the
> > last one will be valid.
> > 2. To use MD5 passwords, you _MUST_ put quotes around the
> > password. For example:
> > password --md5 '$1$WAso4$Z93ELTjxbgLaXvhSF/7cZ/' --> This works fine
> > password --md5 $1$WAso4$Z93ELTjxbgLaXvhSF/7cZ/ --> no quotes, don't work
> > 3. passwords are limited to 64 chars.
>
> Why this limitation?  Well, I think it is not that important :)
>
> > The first patch (patch_1.txt) contains the implementation itself of
> > password management, and MD5 routines (based on the MD5 routines from
> > Grub Legacy)
> >
> > The second patch (patch_2.txt) contains modifications to the module
> > normal to take into account the new command:
> >  - register the command on startup
> >  - add relevant checks and actions in menu.c
> > It also patches the .rmk files to compile.
>
> I wouldn't mind if this was one patch.
>
> > I will let you comment on this, and start working on implementing the
> > 'lock' command in the meanwhile. I hope I'll be able to send a first
> > patch for the lock command by the end of the week.
>
> Great!
>
> Can you please submit changelog entries with your patches?  That makes
> a review easier and it it required before committing patches.
>
> > --
> > Julien RANC
> > julien.ranc@gmail.com
> > --- vanilla_grub2/normal/md5.c        1970-01-01 01:00:00.000000000+0100
> > +++ grub2/normal/md5.c        2007-08-04 12:26:22.000000000 +0200
> > @@ -0,0 +1,303 @@
> > +/* md5.c - an implementation of the MD5 algorithm and MD5 crypt */
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2003,2005,2006,2007  Free Software Foundation, Inc.
>
> This comes from GRUB Legacy?
>
> > +  /* Round 1 */
> > +  for (i = 0; i < 16; i++)
> > +    {
> > +      tmp = a + F (b, c, d) + grub_le_to_cpu32 (x[i]) + T[i];
> > +      tmp = ROTATE_LEFT (tmp, s1[i & 3]);
> > +      tmp += b;
> > +      a = d; d = c; c = b; b = tmp;
>
> Please use separate lines.  Please do the same below.
>
> > +/* If CHECK is true, check a password for correctness. Returns 0
> > +   if password was correct, and a value != 0 for error, similarly
> > +   to strcmp.
> > +   If CHECK is false, crypt KEY and save the result in CRYPTED.
> > +   CRYPTED must have a salt.  */
>
> This is quite an awkward interface, IMO.  You you use both?  Can you
> make two functions out of this easily?
>
> > +  p = salt + saltlen + 1;
> > +  for (i = 0; i < 5; i++)
> > +    {
> > +      unsigned int w =
> > +     digest[i == 4 ? 5 : 12+i] | (digest[6+i] << 8) | (digest[i] <<
> 16);
>
> Please put spaces around the "+".  Please put this line on multiple
> lines.  When you use Emacs use "= ( ... );" and let Emacs format these
> lines for you.
>
> > +      for (n = 4; n-- > 0;)
>
> Are you sure this is right?
>
> > --- vanilla_grub2/normal/password.c   1970-01-01 01:00:00.000000000+0100
> > +++ grub2/normal/password.c   2007-08-05 16:48:31.000000000 +0200
> > @@ -0,0 +1,249 @@
> > +/* password.c - Password helper function for other modules */
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2003,2004,2005,2006  Free Software Foundation, Inc.
>
> Did you use GRUB Legacy code?
>
> > + *  This program is free software; you can redistribute it and/or
> modify
> > + *  it under the terms of the GNU General Public License as published
> by
> > + *  the Free Software Foundation; either version 2 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  This program is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with this program; if not, write to the Free Software
> > + *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
> > + */
> > +
> > +#include <grub/dl.h>
> > +#include <grub/password.h>
> > +#include <grub/err.h>                /* for error codes */
> > +#include <grub/mm.h>         /* for memory mngt */
> > +#include <grub/misc.h>               /* for string manipulation */
> > +#include <grub/normal.h>
> > +#include <grub/md5.h>
>
> For comments, please start with a uppercase letter.  End with a '.'
> followed by two spaces before the "*/".  Can you check all your
> comments for this?  This applies in general.  I think the comments
> above a bit useless.
>
> > +/**
> > + * The global password, used as default.
> > + */
>
> Please use comments like:
> /* The global password, used as default.  */
>
> > +static grub_password_t global_password = 0;
>
> The "= 0" can be left away.  This is done by default.
>
> > +/* Declare private functions */
> > +int check_plain_text(const char *entered, const char *correct);
> > +int check_md5(const char *entered, const char *correct);
>
> What is this?  If they are private, better leave the comment away and
> declare them as static.  I am actually quite sure most functions in
> this file should be static.
>
> > +grub_err_t
> > +grub_password_command(struct grub_arg_list *state,
> > +                   int                  argc,
> > +                   char                 **args)
>
> Please format this according to the GCS.  Thus one space between the
> type and variable name.
>
> > +{
> > +  if (argc <= 0)
> > +    goto fail;                       /* too few arguments */
>
> I prefer comments before the line.  Comments on the same line tend to
> get messy.
>
> > +  if (argc > 2)
> > +    goto fail;                       /* too many arguments */
>
> Please just use return.  Possibly even with a clear error message.
>
> > +  if (global_password == 0)
> > +    {
> > +      global_password = grub_malloc(sizeof(global_password));
>
> Add a space between grub_malloc and '('.  Can you please check this
> for all function calls?
>
> > +  /* set the password type */
> > +  if (state[0].set)
> > +      global_password->type = GRUB_PASSWORD_TYPE_MD5;
> > +  else
> > +      global_password->type = GRUB_PASSWORD_TYPE_PLAIN_TEXT;
>
> Why would we actually allow plain text passwords?  Do we really want
> to allow people to harm themselves? :)
>
> > +  global_password->authenticated = 0;
> > +
> > +  /* OK, done */
> > +  return GRUB_ERR_NONE;
> > +
> > +
> > + fail:
> > +  return GRUB_ERR_INVALID_COMMAND;
>
> This label is not needed.  If this just returns, we can do that
> instead of jumping here.  Never return an error without using
> "grub_error".
>
> > +grub_password_t
> > +grub_password_create_password(grub_password_type_t type,
> > +                           const char           *password,
> > +                           const char           *next_file)
>
> Please fix this formatting.  Same for the other functions.
>
> > +{
> > +  if ( password == 0 )
> > +    goto fail;
> > +
> > +  if ( next_file == 0 )
> > +    goto fail;
>
> I would use (! password) or (password == NULL)
>
> > +  if ( type == GRUB_PASSWORD_TYPE_UNSUPPORTED )
> > +    goto fail;
>
> How could this happen?
>
> > +  grub_password_t passwd;
> > +  passwd = grub_malloc( sizeof(passwd) );
> > +  passwd->type = type;
> > +  passwd->password = grub_strdup(password);
> > +  passwd->next_file = grub_strdup(next_file);
> > +  passwd->authenticated = 0;
>
> Please check each of these allocations to see if they succeed.  If
> they don't, please deallocate all before the failing one.  This is
> actually how we usually use "fail:".  On error you could use
> grub_password_free_password, I guess.
>
> > +void
> > +grub_password_free_password(grub_password_t password)
>
> How about just "grub_password_free"?
>
> > +{
> > +  if (password == 0)
> > +    goto finished;
>
> > +  if (password->password != 0)
> > +    grub_free(password->password);
>
> No need to check this, grub_free does this for you.
>
> > +  if (password->next_file != 0)
> > +    grub_free(password->next_file);
>
> Same here.
>
> > +int
> > +grub_password_is_password_set(void)
> > +{
> > +  return (global_password != 0);
> > +}
>
> Can't this be checked by the called instead?
>
> > +int
> > +grub_password_is_user_authenticated(grub_password_t password)
>
> Please add a space.
>
> > +{
> > +  grub_password_t passwd;
> > +  int result;
> > +
> > +  if ( password != 0 )
>
> Please use:
>
> if (password != 0)
>
> Can you do this for all the if-statements?
>
> > +    passwd = password;
> > +  else
> > +    passwd = global_password;
> > +
> > +  if ( passwd == 0 )
> > +    {
> > +      /* No password set : let's say it is OK */
> > +      result = 1;
>
> Are you sure?  Can't this be cought earlier?
>
> > +    }
> > +  else
> > +    {
> > +      result = passwd->authenticated;
> > +    }
>
> No need for these parenthesis.
>
> > +  /* If no password set nor passed, OK */
> > +  if (checked_passwd == 0) {
> > +    check_result = 0;
> > +    goto end_check;
>
> Just return 0 here.
>
> > +char*
>
> char *
>
> > +grub_password_get_next_file(void)
> > +{
> > +  if (global_password == 0)
> > +    return 0;
> > +
> > +  if (grub_password_is_user_authenticated(0) == 0)
> > +    return 0;
> > +
> > +  if (global_password->next_file == 0)
> > +    return 0;
> > +
> > +  return grub_strdup(global_password->next_file);
> > +}
>
> Will the callers handle this error?  I think it is a bit hard because
> you also return 0 in other cases, in which there is no grub_errno set.
>
> > +/* Start of private functions */
> > +
>
> Useless whiteline.
>
> > +int
> > +check_plain_text(const char *entered,
> > +              const char *correct)
> > +{
> > +  int result;
> > +  result = grub_strcmp(entered, correct);
> > +  if (result != 0)
> > +    result = -1;
> > +
> > +  return result;
> > +}
>
> I think this function is not really needed.
>
> > --- vanilla_grub2/include/grub/md5.h  1970-01-01 01:00:00.000000000+0100
> > +++ grub2/include/grub/md5.h  2007-08-04 12:44:46.000000000 +0200
> > @@ -0,0 +1,30 @@
> > +/* md5.c - an implementation of the MD5 algorithm and MD5 crypt */
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2003,2005,2006,2007  Free Software Foundation, Inc.
>
> What is the origen of this file?
>
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as published
> by
> > + *  the Free Software Foundation, either version 3 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +
> > +/* If CHECK is true, check a password for correctness. Returns 0
> > +   if password was correct, and a value != 0 for error, similarly
> > +   to strcmp.
> > +   If CHECK is false, crypt KEY and save the result in CRYPTED.
> > +   CRYPTED must have a salt.  */
> > +extern int grub_md5_password (const char *key, char *crypted, int
> check);
>
> No need for the extern keyword, I think this is even wrong.
>
> > +/* For convenience.  */
> > +#define grub_md5_check_password(key,crypted) grub_md5_password((key),
> (crypted), 1)
> > +#define grub_md5_make_password(key,crypted)  grub_md5_password((key),
> (crypted), 0)
>
> It would be better to actually make these functions.
>
> Can you please add an include guard?
>
> > --- vanilla_grub2/include/grub/password.h     1970-01-01 01:00:
> 00.000000000 +0100
> > +++ grub2/include/grub/password.h     2007-08-05 16:49:06.000000000+0200
> > @@ -0,0 +1,147 @@
> > +/* password.h - Header file for password management */
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2003,2005  Free Software Foundation, Inc.
>
> Where was this based on?  Shouldn't 2007 be added?
>
> > + *  GRUB is free software; you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as published
> by
> > + *  the Free Software Foundation; either version 2 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  This program is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with GRUB; if not, write to the Free Software
> > + *  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
> > + */
> > +
> > +#ifndef GRUB_PASSWORD_H
> > +#define GRUB_PASSWORD_H 1
> > +
> > +
> > +#include <grub/arg.h>
> > +
> > +/* The max length of the password, in chars */
> > +#define GRUB_PASSWORD_MAX_LENGTH 64
>
> Is a maximum really required?
>
> > +/* the password types */
> > +enum grub_password_type
> > +  {
> > +    GRUB_PASSWORD_TYPE_UNSUPPORTED,
> > +    GRUB_PASSWORD_TYPE_PLAIN_TEXT,
> > +    GRUB_PASSWORD_TYPE_MD5
> > +  };
> > +typedef enum grub_password_type grub_password_type_t;
> > +
> > +
> > +/* structure holding a password */
> > +struct grub_password
> > +{
> > +  char *password;            /* The password.  */
> > +  grub_password_type_t type; /* The type.  */
> > +  char *next_file;           /* The file to jump after auth */
> > +  int  authenticated;                /* Flag for passwd verification
> status */
> > +};
> > +typedef struct grub_password *grub_password_t;
> > +
> > +/* The options available for the 'password' command */
> > +static const struct grub_arg_option grub_password_arg_options[] =
> > +  {
> > +    {"md5", 'm', GRUB_ARG_OPTION_OPTIONAL, "indicates the password is
> encrypted with MD5", 0, ARG_TYPE_NONE},
> > +    {0, 0, 0, 0, 0, 0}
> > +  };
>
> This doesn't belong here and should go into password.c.  Please have a
> look at hello/hello.c how to deal with this.
>
> > +/* Helper functions */
> > +
> > +/**
> > + * @brief The 'password' command itself
> > + *
> > + * This is the callback to execute a 'password' command from a
> > + * script.
> > + * See normal.h for information on the parameters
> > +  */
>
> We do not use doxygen or so.  Please use these '*'s but try to match
> the commenting style used in GRUB 2.
>
> > +grub_err_t
> > +grub_password_command(struct grub_arg_list *state,
> > +                   int                  argc,
> > +                   char                 **args);
> > +
> > +/**
> > + * @bried Create a grub_password_t structure based on entered params
> > + *
> > + * This function is helpful for the 'lock' command to generate the
> > + * password against which the user password will be checked.
> > + *
> > + * @param[in] type the password type
> > + * @param[in] password the password
> > + *
> > + * @returns a grub_password_t object properly filled
> > + * @returns 0 is invalid params are passed
> > + */
>
> Same here.
>
> I think this function should be static so it should not be included in
> the header file.  I think this is also the case for some other
> functions.
>
> > Index: conf/i386-efi.rmk
> > ===================================================================
> > RCS file: /sources/grub/grub2/conf/i386-efi.rmk,v
> > retrieving revision 1.19
> > diff -u -p -r1.19 i386-efi.rmk
> > --- conf/i386-efi.rmk 2 Aug 2007 19:12:52 -0000       1.19
> > +++ conf/i386-efi.rmk 5 Aug 2007 15:18:51 -0000
> > @@ -109,6 +109,7 @@ normal_mod_SOURCES = normal/arg.c normal
> >       normal/completion.c normal/execute.c            \
> >       normal/function.c normal/lexer.c normal/main.c normal/menu.c    \
> >       normal/menu_entry.c normal/misc.c grub_script.tab.c             \
> > +     normal/password.c normal/md5.c                                  \
> >       normal/script.c normal/i386/setjmp.S
> >  normal_mod_CFLAGS = $(COMMON_CFLAGS)
> >  normal_mod_ASFLAGS = $(COMMON_ASFLAGS)
> > Index: conf/i386-pc.rmk
>
> I think password should be added as a command (module).
>
> > ===================================================================
> > RCS file: /sources/grub/grub2/normal/command.c,v
> > retrieving revision 1.19
> > diff -u -p -r1.19 command.c
> > --- normal/command.c  21 Jul 2007 23:32:29 -0000      1.19
> > +++ normal/command.c  5 Aug 2007 15:18:52 -0000
> > @@ -25,6 +25,7 @@
> >  #include <grub/dl.h>
> >  #include <grub/parser.h>
> >  #include <grub/script.h>
> > +#include <grub/password.h>
> >
> >  static grub_command_t grub_command_list;
> >
> > @@ -391,4 +392,8 @@ grub_command_init (void)
> >
> >    grub_register_command ("lsmod", lsmod_command,
> GRUB_COMMAND_FLAG_BOTH,
> >                        "lsmod", "Show loaded modules.", 0);
> > +
> > +  grub_register_command ("password", grub_password_command,
> GRUB_COMMAND_FLAG_MENU,
> > +                      "password [--MD5] PASSWORD [NEXT_FILE]", "Set a
> password",
> > +                      grub_password_arg_options);
> >  }
>
> This belongs in password.c.  Just make a module out of it.
>
> > Index: normal/menu.c
> > ===================================================================
> > RCS file: /sources/grub/grub2/normal/menu.c,v
> > retrieving revision 1.18
> > diff -u -p -r1.18 menu.c
> > --- normal/menu.c     21 Jul 2007 23:32:29 -0000      1.18
> > +++ normal/menu.c     5 Aug 2007 15:18:52 -0000
> > @@ -24,6 +24,9 @@
> >  #include <grub/machine/time.h>
> >  #include <grub/env.h>
> >  #include <grub/script.h>
> > +#include <grub/password.h>
> > +
> > +int ask_and_check_password(void);
> >
> >  static void
> >  draw_border (void)
> > @@ -76,9 +79,18 @@ print_message (int nested, int edit)
> >        grub_printf ("\n\
> >        Use the %C and %C keys to select which entry is highlighted.\n",
> >                  (grub_uint32_t) GRUB_TERM_DISP_UP, (grub_uint32_t)
> GRUB_TERM_DISP_DOWN);
> > -      grub_printf ("\
> > +      if ( grub_password_is_user_authenticated(0) == 1 )
> > +     {
> > +       grub_printf ("\
> >        Press enter to boot the selected OS, \'e\' to edit the\n\
> >        commands before booting or \'c\' for a command-line.");
> > +     }
> > +      else
> > +     {
> > +       grub_printf ("\
> > +      Press \'p\' to enter password and unlock command-line and\n\
> > +      menu entry edition.");
> > +     }
>
> Please do not make normal.mod depend on password.c.  How about adding
> a function to register authentication functions?  In that case this
> will all take place elsewhere and normal.mod does not have to include
> all these authentication functions.
>
> So there will be a call back function (or even a list of those) that
> could be used to authenticate the user.
>
> This will be more flexible and make it possible to use other ways to
> authenticate.  Perhaps some hardware dongle or so?
>
> >           case 'e':
> > +           if ( grub_password_is_user_authenticated(0) != 1 )
> > +             {
> > +               if (ask_and_check_password() == 0)
> > +                 goto proceed_edition;
> > +               goto refresh;
> > +             }
> > +
> > +         proceed_edition:
>
> If you use (ask_and_check_password() != 0) you can avoid the label.
>
> >             grub_menu_entry_run (get_entry (menu, first + offset));
> >             goto refresh;
> > -
> > +
> > +         case 'p':
> > +           /* Authenticate voluntarily and go to next file is any */
> > +           if ( grub_password_is_password_set() != 0 )
> > +             {
> > +               if (ask_and_check_password() == 0)
> > +                 {
> > +                   /* Check if there is a next file specified... */
> > +                   char *next_file = grub_password_get_next_file();
> > +                   if (next_file == 0)
> > +                     goto refresh;
> > +
> > +                   grub_normal_execute( (const char*) next_file, 1);
> > +                   goto refresh;
> > +                 }
> > +             }
> > +           goto refresh;
> > +
>
> How does this work with files and stuff?
>
> > +int
> > +ask_and_check_password(void)
> > +{
> > +  int ret;
> > +  int cmdline_ret;
> > +  char entered[GRUB_PASSWORD_MAX_LENGTH + 1];
> > +  grub_memset(entered, 0, sizeof(entered));
> > +
> > +  /* Clear password zone, and prompt for password*/
> > +  grub_gotoxy (0, GRUB_TERM_HEIGHT - 3);
> > +  grub_printf ("\
> >
> +                                                                        ");
> > +  grub_gotoxy (0, GRUB_TERM_HEIGHT - 3);
> > +  cmdline_ret = grub_cmdline_get("   Password : ",
> > +                                   entered,
> > +                                   GRUB_PASSWORD_MAX_LENGTH,
> > +                                   '*',
> > +                                   0);
> > +  if (cmdline_ret == 0)
> > +    goto failed;             /* User taped ESC */
> > +
> > +  if (grub_password_check_password(entered, 0) == 0)
> > +    goto success;
> > +
> > + failed:
> > +  return -1;
> > +
> > + success:
> > +  return 0;
> > +
> > +}
>
> Perhaps this belongs in password.c?
>
> --
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Julien RANC
julien.ranc@gmail.com

------=_Part_136614_3897046.1186489036758
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

First of all, thanks for reviewing my code.<br><br>I&#39;ll try to make a grouped response for most of your points :<br><br>&nbsp;- code formatting will be updated to GCS and with your comments<br>&nbsp;- md5.c/h comes from Grub Legacy, just a bit adapted to use Grub2 memory functions (malloc, memset, endianness). Therefore, code works correctly, or at least in a coherent way with respect to Grub Legacy. I can try to make the code clearer if needed... Other code is made from scratch.
<br>&nbsp;- limit to password of 64 chars is to have a max buffer size when asking for the password. It could be greater if required. But will someone really use &gt;64chars plain text password ?<br>&nbsp;- plain text passwords are indeed very insecure, but I kept them, as it was possible in Grub legacy. Should I remove them ?
<br>&nbsp;- dependency between normal.mod and password: if I put the grub_register_command in password.c, then password.mod depends on normal.mod, but normal.mod also depends on password.mod for password checks in menu.c... I did not find a way to work around this. I am however convinced this would be better. The idea of callbacks seems nice... to be further investigated.
<br><br>I&#39;ll first reformat this code and clean it according to these remarks (and others if more come), and submit a new updated patch, along with the &quot;lock&quot; command that I have now implemented.<br><br><div>
<span class="gmail_quote">2007/8/7, Marco Gerards &lt;<a href="mailto:mgerards@xs4all.nl">mgerards@xs4all.nl</a>&gt;:</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Julien RANC &lt;<a href="mailto:julien.ranc@gmail.com">julien.ranc@gmail.com</a>&gt; writes:<br><br>Hi,<br><br>&gt; Here is my first patch for Grub2, so I hope it won&#39;t be too bad, and<br>&gt; by advance, all my apologies for the probable errors ;-) So, please,
<br>&gt; comment gently...<br><br>I&#39;ll try... :-)<br><br>&gt; These 2 patch add support for the &#39;password&#39; command, with the syntax<br>&gt; I proposed in my mail from August 1st.<br><br>:-)<br><br>&gt; Just a few remarks:
<br>&gt; 1. if you use several &#39;password&#39; commands in the grub.cfg, only the<br>&gt; last one will be valid.<br>&gt; 2. To use MD5 passwords, you _MUST_ put quotes around the<br>&gt; password. For example:<br>&gt; password --md5 &#39;$1$WAso4$Z93ELTjxbgLaXvhSF/7cZ/&#39; --&gt; This works fine
<br>&gt; password --md5 $1$WAso4$Z93ELTjxbgLaXvhSF/7cZ/ --&gt; no quotes, don&#39;t work<br>&gt; 3. passwords are limited to 64 chars.<br><br>Why this limitation?&nbsp;&nbsp;Well, I think it is not that important :)<br><br>&gt; The first patch (patch_1.txt) contains the implementation itself of
<br>&gt; password management, and MD5 routines (based on the MD5 routines from<br>&gt; Grub Legacy)<br>&gt;<br>&gt; The second patch (patch_2.txt) contains modifications to the module<br>&gt; normal to take into account the new command:
<br>&gt;&nbsp;&nbsp;- register the command on startup<br>&gt;&nbsp;&nbsp;- add relevant checks and actions in menu.c<br>&gt; It also patches the .rmk files to compile.<br><br>I wouldn&#39;t mind if this was one patch.<br><br>&gt; I will let you comment on this, and start working on implementing the
<br>&gt; &#39;lock&#39; command in the meanwhile. I hope I&#39;ll be able to send a first<br>&gt; patch for the lock command by the end of the week.<br><br>Great!<br><br>Can you please submit changelog entries with your patches?&nbsp;&nbsp;That makes
<br>a review easier and it it required before committing patches.<br><br>&gt; --<br>&gt; Julien RANC<br>&gt; <a href="mailto:julien.ranc@gmail.com">julien.ranc@gmail.com</a><br>&gt; --- vanilla_grub2/normal/md5.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;1970-01-01 01:00:
00.000000000 +0100<br>&gt; +++ grub2/normal/md5.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;2007-08-04 12:26:22.000000000 +0200<br>&gt; @@ -0,0 +1,303 @@<br>&gt; +/* md5.c - an implementation of the MD5 algorithm and MD5 crypt */<br>&gt; +/*<br>&gt; + *&nbsp;&nbsp;GRUB&nbsp;&nbsp;--&nbsp;&nbsp;GRand Unified Bootloader
<br>&gt; + *&nbsp;&nbsp;Copyright (C) 2003,2005,2006,2007&nbsp;&nbsp;Free Software Foundation, Inc.<br><br>This comes from GRUB Legacy?<br><br>&gt; +&nbsp;&nbsp;/* Round 1 */<br>&gt; +&nbsp;&nbsp;for (i = 0; i &lt; 16; i++)<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;{<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;tmp = a + F (b, c, d) + grub_le_to_cpu32 (x[i]) + T[i];
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;tmp = ROTATE_LEFT (tmp, s1[i &amp; 3]);<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;tmp += b;<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;a = d; d = c; c = b; b = tmp;<br><br>Please use separate lines.&nbsp;&nbsp;Please do the same below.<br><br>&gt; +/* If CHECK is true, check a password for correctness. Returns 0
<br>&gt; +&nbsp;&nbsp; if password was correct, and a value != 0 for error, similarly<br>&gt; +&nbsp;&nbsp; to strcmp.<br>&gt; +&nbsp;&nbsp; If CHECK is false, crypt KEY and save the result in CRYPTED.<br>&gt; +&nbsp;&nbsp; CRYPTED must have a salt.&nbsp;&nbsp;*/<br><br>
This is quite an awkward interface, IMO.&nbsp;&nbsp;You you use both?&nbsp;&nbsp;Can you<br>make two functions out of this easily?<br><br>&gt; +&nbsp;&nbsp;p = salt + saltlen + 1;<br>&gt; +&nbsp;&nbsp;for (i = 0; i &lt; 5; i++)<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;{<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;unsigned int w =
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp; digest[i == 4 ? 5 : 12+i] | (digest[6+i] &lt;&lt; 8) | (digest[i] &lt;&lt; 16);<br><br>Please put spaces around the &quot;+&quot;.&nbsp;&nbsp;Please put this line on multiple<br>lines.&nbsp;&nbsp;When you use Emacs use &quot;= ( ... );&quot; and let Emacs format these
<br>lines for you.<br><br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;for (n = 4; n-- &gt; 0;)<br><br>Are you sure this is right?<br><br>&gt; --- vanilla_grub2/normal/password.c&nbsp;&nbsp; 1970-01-01 01:00:00.000000000 +0100<br>&gt; +++ grub2/normal/password.c&nbsp;&nbsp; 2007-08-05 16:48:
31.000000000 +0200<br>&gt; @@ -0,0 +1,249 @@<br>&gt; +/* password.c - Password helper function for other modules */<br>&gt; +/*<br>&gt; + *&nbsp;&nbsp;GRUB&nbsp;&nbsp;--&nbsp;&nbsp;GRand Unified Bootloader<br>&gt; + *&nbsp;&nbsp;Copyright (C) 2003,2004,2005,2006&nbsp;&nbsp;Free Software Foundation, Inc.
<br><br>Did you use GRUB Legacy code?<br><br>&gt; + *&nbsp;&nbsp;This program is free software; you can redistribute it and/or modify<br>&gt; + *&nbsp;&nbsp;it under the terms of the GNU General Public License as published by<br>&gt; + *&nbsp;&nbsp;the Free Software Foundation; either version 2 of the License, or
<br>&gt; + *&nbsp;&nbsp;(at your option) any later version.<br>&gt; + *<br>&gt; + *&nbsp;&nbsp;This program is distributed in the hope that it will be useful,<br>&gt; + *&nbsp;&nbsp;but WITHOUT ANY WARRANTY; without even the implied warranty of<br>&gt; + *&nbsp;&nbsp;MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.&nbsp;&nbsp;See the
<br>&gt; + *&nbsp;&nbsp;GNU General Public License for more details.<br>&gt; + *<br>&gt; + *&nbsp;&nbsp;You should have received a copy of the GNU General Public License<br>&gt; + *&nbsp;&nbsp;along with this program; if not, write to the Free Software
<br>&gt; + *&nbsp;&nbsp;Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.<br>&gt; + */<br>&gt; +<br>&gt; +#include &lt;grub/dl.h&gt;<br>&gt; +#include &lt;grub/password.h&gt;<br>&gt; +#include &lt;grub/err.h&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/* for error codes */
<br>&gt; +#include &lt;grub/mm.h&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* for memory mngt */<br>&gt; +#include &lt;grub/misc.h&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* for string manipulation */<br>&gt; +#include &lt;grub/normal.h&gt;<br>&gt; +#include &lt;grub/md5.h&gt;
<br><br>For comments, please start with a uppercase letter.&nbsp;&nbsp;End with a &#39;.&#39;<br>followed by two spaces before the &quot;*/&quot;.&nbsp;&nbsp;Can you check all your<br>comments for this?&nbsp;&nbsp;This applies in general.&nbsp;&nbsp;I think the comments
<br>above a bit useless.<br><br>&gt; +/**<br>&gt; + * The global password, used as default.<br>&gt; + */<br><br>Please use comments like:<br>/* The global password, used as default.&nbsp;&nbsp;*/<br><br>&gt; +static grub_password_t global_password = 0;
<br><br>The &quot;= 0&quot; can be left away.&nbsp;&nbsp;This is done by default.<br><br>&gt; +/* Declare private functions */<br>&gt; +int check_plain_text(const char *entered, const char *correct);<br>&gt; +int check_md5(const char *entered, const char *correct);
<br><br>What is this?&nbsp;&nbsp;If they are private, better leave the comment away and<br>declare them as static.&nbsp;&nbsp;I am actually quite sure most functions in<br>this file should be static.<br><br>&gt; +grub_err_t<br>&gt; +grub_password_command(struct grub_arg_list *state,
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; int&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;argc,<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; char&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; **args)<br><br>Please format this according to the GCS.&nbsp;&nbsp;Thus one space between the<br>type and variable name.<br><br>
&gt; +{<br>&gt; +&nbsp;&nbsp;if (argc &lt;= 0)<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;goto fail;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* too few arguments */<br><br>I prefer comments before the line.&nbsp;&nbsp;Comments on the same line tend to<br>get messy.<br><br>&gt; +&nbsp;&nbsp;if (argc &gt; 2)
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;goto fail;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* too many arguments */<br><br>Please just use return.&nbsp;&nbsp;Possibly even with a clear error message.<br><br>&gt; +&nbsp;&nbsp;if (global_password == 0)<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;{<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;global_password = grub_malloc(sizeof(global_password));
<br><br>Add a space between grub_malloc and &#39;(&#39;.&nbsp;&nbsp;Can you please check this<br>for all function calls?<br><br>&gt; +&nbsp;&nbsp;/* set the password type */<br>&gt; +&nbsp;&nbsp;if (state[0].set)<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;global_password-&gt;type = GRUB_PASSWORD_TYPE_MD5;
<br>&gt; +&nbsp;&nbsp;else<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;global_password-&gt;type = GRUB_PASSWORD_TYPE_PLAIN_TEXT;<br><br>Why would we actually allow plain text passwords?&nbsp;&nbsp;Do we really want<br>to allow people to harm themselves? :)<br><br>&gt; +&nbsp;&nbsp;global_password-&gt;authenticated = 0;
<br>&gt; +<br>&gt; +&nbsp;&nbsp;/* OK, done */<br>&gt; +&nbsp;&nbsp;return GRUB_ERR_NONE;<br>&gt; +<br>&gt; +<br>&gt; + fail:<br>&gt; +&nbsp;&nbsp;return GRUB_ERR_INVALID_COMMAND;<br><br>This label is not needed.&nbsp;&nbsp;If this just returns, we can do that<br>
instead of jumping here.&nbsp;&nbsp;Never return an error without using<br>&quot;grub_error&quot;.<br><br>&gt; +grub_password_t<br>&gt; +grub_password_create_password(grub_password_type_t type,<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; const char&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *password,
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; const char&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; *next_file)<br><br>Please fix this formatting.&nbsp;&nbsp;Same for the other functions.<br><br>&gt; +{<br>&gt; +&nbsp;&nbsp;if ( password == 0 )<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;goto fail;<br>&gt; +<br>&gt; +&nbsp;&nbsp;if ( next_file == 0 )
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;goto fail;<br><br>I would use (! password) or (password == NULL)<br><br>&gt; +&nbsp;&nbsp;if ( type == GRUB_PASSWORD_TYPE_UNSUPPORTED )<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;goto fail;<br><br>How could this happen?<br><br>&gt; +&nbsp;&nbsp;grub_password_t passwd;
<br>&gt; +&nbsp;&nbsp;passwd = grub_malloc( sizeof(passwd) );<br>&gt; +&nbsp;&nbsp;passwd-&gt;type = type;<br>&gt; +&nbsp;&nbsp;passwd-&gt;password = grub_strdup(password);<br>&gt; +&nbsp;&nbsp;passwd-&gt;next_file = grub_strdup(next_file);<br>&gt; +&nbsp;&nbsp;passwd-&gt;authenticated = 0;
<br><br>Please check each of these allocations to see if they succeed.&nbsp;&nbsp;If<br>they don&#39;t, please deallocate all before the failing one.&nbsp;&nbsp;This is<br>actually how we usually use &quot;fail:&quot;.&nbsp;&nbsp;On error you could use
<br>grub_password_free_password, I guess.<br><br>&gt; +void<br>&gt; +grub_password_free_password(grub_password_t password)<br><br>How about just &quot;grub_password_free&quot;?<br><br>&gt; +{<br>&gt; +&nbsp;&nbsp;if (password == 0)
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;goto finished;<br><br>&gt; +&nbsp;&nbsp;if (password-&gt;password != 0)<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;grub_free(password-&gt;password);<br><br>No need to check this, grub_free does this for you.<br><br>&gt; +&nbsp;&nbsp;if (password-&gt;next_file != 0)
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;grub_free(password-&gt;next_file);<br><br>Same here.<br><br>&gt; +int<br>&gt; +grub_password_is_password_set(void)<br>&gt; +{<br>&gt; +&nbsp;&nbsp;return (global_password != 0);<br>&gt; +}<br><br>Can&#39;t this be checked by the called instead?
<br><br>&gt; +int<br>&gt; +grub_password_is_user_authenticated(grub_password_t password)<br><br>Please add a space.<br><br>&gt; +{<br>&gt; +&nbsp;&nbsp;grub_password_t passwd;<br>&gt; +&nbsp;&nbsp;int result;<br>&gt; +<br>&gt; +&nbsp;&nbsp;if ( password != 0 )
<br><br>Please use:<br><br>if (password != 0)<br><br>Can you do this for all the if-statements?<br><br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;passwd = password;<br>&gt; +&nbsp;&nbsp;else<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;passwd = global_password;<br>&gt; +<br>&gt; +&nbsp;&nbsp;if ( passwd == 0 )
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;{<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/* No password set : let&#39;s say it is OK */<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;result = 1;<br><br>Are you sure?&nbsp;&nbsp;Can&#39;t this be cought earlier?<br><br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;}<br>&gt; +&nbsp;&nbsp;else<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;{<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;result = passwd-&gt;authenticated;
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;}<br><br>No need for these parenthesis.<br><br>&gt; +&nbsp;&nbsp;/* If no password set nor passed, OK */<br>&gt; +&nbsp;&nbsp;if (checked_passwd == 0) {<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;check_result = 0;<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;goto end_check;<br><br>Just return 0 here.
<br><br>&gt; +char*<br><br>char *<br><br>&gt; +grub_password_get_next_file(void)<br>&gt; +{<br>&gt; +&nbsp;&nbsp;if (global_password == 0)<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;return 0;<br>&gt; +<br>&gt; +&nbsp;&nbsp;if (grub_password_is_user_authenticated(0) == 0)
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;return 0;<br>&gt; +<br>&gt; +&nbsp;&nbsp;if (global_password-&gt;next_file == 0)<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;return 0;<br>&gt; +<br>&gt; +&nbsp;&nbsp;return grub_strdup(global_password-&gt;next_file);<br>&gt; +}<br><br>Will the callers handle this error?&nbsp;&nbsp;I think it is a bit hard because
<br>you also return 0 in other cases, in which there is no grub_errno set.<br><br>&gt; +/* Start of private functions */<br>&gt; +<br><br>Useless whiteline.<br><br>&gt; +int<br>&gt; +check_plain_text(const char *entered,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;const char *correct)<br>&gt; +{<br>&gt; +&nbsp;&nbsp;int result;<br>&gt; +&nbsp;&nbsp;result = grub_strcmp(entered, correct);<br>&gt; +&nbsp;&nbsp;if (result != 0)<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;result = -1;<br>&gt; +<br>&gt; +&nbsp;&nbsp;return result;<br>&gt; +}
<br><br>I think this function is not really needed.<br><br>&gt; --- vanilla_grub2/include/grub/md5.h&nbsp;&nbsp;1970-01-01 01:00:00.000000000 +0100<br>&gt; +++ grub2/include/grub/md5.h&nbsp;&nbsp;2007-08-04 12:44:46.000000000 +0200<br>&gt; @@ -0,0 +1,30 @@
<br>&gt; +/* md5.c - an implementation of the MD5 algorithm and MD5 crypt */<br>&gt; +/*<br>&gt; + *&nbsp;&nbsp;GRUB&nbsp;&nbsp;--&nbsp;&nbsp;GRand Unified Bootloader<br>&gt; + *&nbsp;&nbsp;Copyright (C) 2003,2005,2006,2007&nbsp;&nbsp;Free Software Foundation, Inc.<br><br>
What is the origen of this file?<br><br>&gt; + *&nbsp;&nbsp;GRUB is free software: you can redistribute it and/or modify<br>&gt; + *&nbsp;&nbsp;it under the terms of the GNU General Public License as published by<br>&gt; + *&nbsp;&nbsp;the Free Software Foundation, either version 3 of the License, or
<br>&gt; + *&nbsp;&nbsp;(at your option) any later version.<br>&gt; + *<br>&gt; + *&nbsp;&nbsp;GRUB is distributed in the hope that it will be useful,<br>&gt; + *&nbsp;&nbsp;but WITHOUT ANY WARRANTY; without even the implied warranty of<br>&gt; + *&nbsp;&nbsp;MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.&nbsp;&nbsp;See the
<br>&gt; + *&nbsp;&nbsp;GNU General Public License for more details.<br>&gt; + *<br>&gt; + *&nbsp;&nbsp;You should have received a copy of the GNU General Public License<br>&gt; + *&nbsp;&nbsp;along with GRUB.&nbsp;&nbsp;If not, see &lt;<a href="http://www.gnu.org/licenses/">
http://www.gnu.org/licenses/</a>&gt;.<br>&gt; + */<br>&gt; +<br>&gt; +<br>&gt; +/* If CHECK is true, check a password for correctness. Returns 0<br>&gt; +&nbsp;&nbsp; if password was correct, and a value != 0 for error, similarly<br>
&gt; +&nbsp;&nbsp; to strcmp.<br>&gt; +&nbsp;&nbsp; If CHECK is false, crypt KEY and save the result in CRYPTED.<br>&gt; +&nbsp;&nbsp; CRYPTED must have a salt.&nbsp;&nbsp;*/<br>&gt; +extern int grub_md5_password (const char *key, char *crypted, int check);<br>
<br>No need for the extern keyword, I think this is even wrong.<br><br>&gt; +/* For convenience.&nbsp;&nbsp;*/<br>&gt; +#define grub_md5_check_password(key,crypted) grub_md5_password((key), (crypted), 1)<br>&gt; +#define grub_md5_make_password(key,crypted)&nbsp;&nbsp;grub_md5_password((key), (crypted), 0)
<br><br>It would be better to actually make these functions.<br><br>Can you please add an include guard?<br><br>&gt; --- vanilla_grub2/include/grub/password.h&nbsp;&nbsp;&nbsp;&nbsp; 1970-01-01 01:00:00.000000000 +0100<br>&gt; +++ grub2/include/grub/password.h&nbsp;&nbsp;&nbsp;&nbsp; 2007-08-05 16:49:
06.000000000 +0200<br>&gt; @@ -0,0 +1,147 @@<br>&gt; +/* password.h - Header file for password management */<br>&gt; +/*<br>&gt; + *&nbsp;&nbsp;GRUB&nbsp;&nbsp;--&nbsp;&nbsp;GRand Unified Bootloader<br>&gt; + *&nbsp;&nbsp;Copyright (C) 2003,2005&nbsp;&nbsp;Free Software Foundation, Inc.
<br><br>Where was this based on?&nbsp;&nbsp;Shouldn&#39;t 2007 be added?<br><br>&gt; + *&nbsp;&nbsp;GRUB is free software; you can redistribute it and/or modify<br>&gt; + *&nbsp;&nbsp;it under the terms of the GNU General Public License as published by
<br>&gt; + *&nbsp;&nbsp;the Free Software Foundation; either version 2 of the License, or<br>&gt; + *&nbsp;&nbsp;(at your option) any later version.<br>&gt; + *<br>&gt; + *&nbsp;&nbsp;This program is distributed in the hope that it will be useful,<br>
&gt; + *&nbsp;&nbsp;but WITHOUT ANY WARRANTY; without even the implied warranty of<br>&gt; + *&nbsp;&nbsp;MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.&nbsp;&nbsp;See the<br>&gt; + *&nbsp;&nbsp;GNU General Public License for more details.<br>&gt; + *<br>
&gt; + *&nbsp;&nbsp;You should have received a copy of the GNU General Public License<br>&gt; + *&nbsp;&nbsp;along with GRUB; if not, write to the Free Software<br>&gt; + *&nbsp;&nbsp;Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.<br>&gt; + */
<br>&gt; +<br>&gt; +#ifndef GRUB_PASSWORD_H<br>&gt; +#define GRUB_PASSWORD_H 1<br>&gt; +<br>&gt; +<br>&gt; +#include &lt;grub/arg.h&gt;<br>&gt; +<br>&gt; +/* The max length of the password, in chars */<br>&gt; +#define GRUB_PASSWORD_MAX_LENGTH 64
<br><br>Is a maximum really required?<br><br>&gt; +/* the password types */<br>&gt; +enum grub_password_type<br>&gt; +&nbsp;&nbsp;{<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;GRUB_PASSWORD_TYPE_UNSUPPORTED,<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;GRUB_PASSWORD_TYPE_PLAIN_TEXT,<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;GRUB_PASSWORD_TYPE_MD5
<br>&gt; +&nbsp;&nbsp;};<br>&gt; +typedef enum grub_password_type grub_password_type_t;<br>&gt; +<br>&gt; +<br>&gt; +/* structure holding a password */<br>&gt; +struct grub_password<br>&gt; +{<br>&gt; +&nbsp;&nbsp;char *password;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/* The password.&nbsp;&nbsp;*/
<br>&gt; +&nbsp;&nbsp;grub_password_type_t type; /* The type.&nbsp;&nbsp;*/<br>&gt; +&nbsp;&nbsp;char *next_file;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* The file to jump after auth */<br>&gt; +&nbsp;&nbsp;int&nbsp;&nbsp;authenticated;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;/* Flag for passwd verification status */<br>&gt; +};
<br>&gt; +typedef struct grub_password *grub_password_t;<br>&gt; +<br>&gt; +/* The options available for the &#39;password&#39; command */<br>&gt; +static const struct grub_arg_option grub_password_arg_options[] =<br>&gt; +&nbsp;&nbsp;{
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;{&quot;md5&quot;, &#39;m&#39;, GRUB_ARG_OPTION_OPTIONAL, &quot;indicates the password is encrypted with MD5&quot;, 0, ARG_TYPE_NONE},<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;{0, 0, 0, 0, 0, 0}<br>&gt; +&nbsp;&nbsp;};<br><br>This doesn&#39;t belong here and should go into 
password.c.&nbsp;&nbsp;Please have a<br>look at hello/hello.c how to deal with this.<br><br>&gt; +/* Helper functions */<br>&gt; +<br>&gt; +/**<br>&gt; + * @brief The &#39;password&#39; command itself<br>&gt; + *<br>&gt; + * This is the callback to execute a &#39;password&#39; command from a
<br>&gt; + * script.<br>&gt; + * See normal.h for information on the parameters<br>&gt; +&nbsp;&nbsp;*/<br><br>We do not use doxygen or so.&nbsp;&nbsp;Please use these &#39;*&#39;s but try to match<br>the commenting style used in GRUB 2.<br>
<br>&gt; +grub_err_t<br>&gt; +grub_password_command(struct grub_arg_list *state,<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; int&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;argc,<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; char&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; **args);<br>&gt; +<br>&gt; +/**<br>&gt; + * @bried Create a grub_password_t structure based on entered params
<br>&gt; + *<br>&gt; + * This function is helpful for the &#39;lock&#39; command to generate the<br>&gt; + * password against which the user password will be checked.<br>&gt; + *<br>&gt; + * @param[in] type the password type
<br>&gt; + * @param[in] password the password<br>&gt; + *<br>&gt; + * @returns a grub_password_t object properly filled<br>&gt; + * @returns 0 is invalid params are passed<br>&gt; + */<br><br>Same here.<br><br>I think this function should be static so it should not be included in
<br>the header file.&nbsp;&nbsp;I think this is also the case for some other<br>functions.<br><br>&gt; Index: conf/i386-efi.rmk<br>&gt; ===================================================================<br>&gt; RCS file: /sources/grub/grub2/conf/i386-
efi.rmk,v<br>&gt; retrieving revision 1.19<br>&gt; diff -u -p -r1.19 i386-efi.rmk<br>&gt; --- conf/i386-efi.rmk 2 Aug 2007 19:12:52 -0000&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1.19<br>&gt; +++ conf/i386-efi.rmk 5 Aug 2007 15:18:51 -0000<br>&gt; @@ -109,6 +109,7 @@ normal_mod_SOURCES = normal/arg.c normal
<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; normal/completion.c normal/execute.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;\<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; normal/function.c normal/lexer.c normal/main.c normal/menu.c&nbsp;&nbsp;&nbsp;&nbsp;\<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; normal/menu_entry.c normal/misc.c grub_script.tab.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; \
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp; normal/password.c normal/md5.c&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;\<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; normal/script.c normal/i386/setjmp.S<br>&gt;&nbsp;&nbsp;normal_mod_CFLAGS = $(COMMON_CFLAGS)<br>&gt;&nbsp;&nbsp;normal_mod_ASFLAGS = $(COMMON_ASFLAGS)
<br>&gt; Index: conf/i386-pc.rmk<br><br>I think password should be added as a command (module).<br><br>&gt; ===================================================================<br>&gt; RCS file: /sources/grub/grub2/normal/command.c,v
<br>&gt; retrieving revision 1.19<br>&gt; diff -u -p -r1.19 command.c<br>&gt; --- normal/command.c&nbsp;&nbsp;21 Jul 2007 23:32:29 -0000&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;1.19<br>&gt; +++ normal/command.c&nbsp;&nbsp;5 Aug 2007 15:18:52 -0000<br>&gt; @@ -25,6 +25,7 @@<br>
&gt;&nbsp;&nbsp;#include &lt;grub/dl.h&gt;<br>&gt;&nbsp;&nbsp;#include &lt;grub/parser.h&gt;<br>&gt;&nbsp;&nbsp;#include &lt;grub/script.h&gt;<br>&gt; +#include &lt;grub/password.h&gt;<br>&gt;<br>&gt;&nbsp;&nbsp;static grub_command_t grub_command_list;<br>&gt;<br>
&gt; @@ -391,4 +392,8 @@ grub_command_init (void)<br>&gt;<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;grub_register_command (&quot;lsmod&quot;, lsmod_command, GRUB_COMMAND_FLAG_BOTH,<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&quot;lsmod&quot;, &quot;Show loaded modules.&quot;, 0);
<br>&gt; +<br>&gt; +&nbsp;&nbsp;grub_register_command (&quot;password&quot;, grub_password_command, GRUB_COMMAND_FLAG_MENU,<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&quot;password [--MD5] PASSWORD [NEXT_FILE]&quot;, &quot;Set a password&quot;,
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_password_arg_options);<br>&gt;&nbsp;&nbsp;}<br><br>This belongs in password.c.&nbsp;&nbsp;Just make a module out of it.<br><br>&gt; Index: normal/menu.c<br>&gt; ===================================================================
<br>&gt; RCS file: /sources/grub/grub2/normal/menu.c,v<br>&gt; retrieving revision 1.18<br>&gt; diff -u -p -r1.18 menu.c<br>&gt; --- normal/menu.c&nbsp;&nbsp;&nbsp;&nbsp; 21 Jul 2007 23:32:29 -0000&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;1.18<br>&gt; +++ normal/menu.c&nbsp;&nbsp;&nbsp;&nbsp; 5 Aug 2007 15:18:52 -0000
<br>&gt; @@ -24,6 +24,9 @@<br>&gt;&nbsp;&nbsp;#include &lt;grub/machine/time.h&gt;<br>&gt;&nbsp;&nbsp;#include &lt;grub/env.h&gt;<br>&gt;&nbsp;&nbsp;#include &lt;grub/script.h&gt;<br>&gt; +#include &lt;grub/password.h&gt;<br>&gt; +<br>&gt; +int ask_and_check_password(void);
<br>&gt;<br>&gt;&nbsp;&nbsp;static void<br>&gt;&nbsp;&nbsp;draw_border (void)<br>&gt; @@ -76,9 +79,18 @@ print_message (int nested, int edit)<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_printf (&quot;\n\<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Use the %C and %C keys to select which entry is highlighted.\n&quot;,
<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;(grub_uint32_t) GRUB_TERM_DISP_UP, (grub_uint32_t) GRUB_TERM_DISP_DOWN);<br>&gt; -&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;grub_printf (&quot;\<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;if ( grub_password_is_user_authenticated(0) == 1 )<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp; {<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_printf (&quot;\
<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Press enter to boot the selected OS, \&#39;e\&#39; to edit the\n\<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;commands before booting or \&#39;c\&#39; for a command-line.&quot;);<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;else<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp; {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_printf (&quot;\<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Press \&#39;p\&#39; to enter password and unlock command-line and\n\<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;menu entry edition.&quot;);<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br><br>Please do not make normal.mod depend on 
password.c.&nbsp;&nbsp;How about adding<br>a function to register authentication functions?&nbsp;&nbsp;In that case this<br>will all take place elsewhere and normal.mod does not have to include<br>all these authentication functions.<br><br>So there will be a call back function (or even a list of those) that
<br>could be used to authenticate the user.<br><br>This will be more flexible and make it possible to use other ways to<br>authenticate.&nbsp;&nbsp;Perhaps some hardware dongle or so?<br><br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case &#39;e&#39;:<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if ( grub_password_is_user_authenticated(0) != 1 )
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (ask_and_check_password() == 0)<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto proceed_edition;<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto refresh;<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>&gt; +<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; proceed_edition:
<br><br>If you use (ask_and_check_password() != 0) you can avoid the label.<br><br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_menu_entry_run (get_entry (menu, first + offset));<br>&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto refresh;<br>&gt; -<br>&gt; +<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case &#39;p&#39;:
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* Authenticate voluntarily and go to next file is any */<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if ( grub_password_is_password_set() != 0 )<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (ask_and_check_password() == 0)
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* Check if there is a next file specified... */<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; char *next_file = grub_password_get_next_file();<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (next_file == 0)
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto refresh;<br>&gt; +<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; grub_normal_execute( (const char*) next_file, 1);<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto refresh;<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; goto refresh;<br>&gt; +<br><br>How does this work with files and stuff?<br><br>&gt; +int<br>&gt; +ask_and_check_password(void)<br>&gt; +{<br>&gt; +&nbsp;&nbsp;int ret;<br>&gt; +&nbsp;&nbsp;int cmdline_ret;<br>&gt; +&nbsp;&nbsp;char entered[GRUB_PASSWORD_MAX_LENGTH + 1];
<br>&gt; +&nbsp;&nbsp;grub_memset(entered, 0, sizeof(entered));<br>&gt; +<br>&gt; +&nbsp;&nbsp;/* Clear password zone, and prompt for password*/<br>&gt; +&nbsp;&nbsp;grub_gotoxy (0, GRUB_TERM_HEIGHT - 3);<br>&gt; +&nbsp;&nbsp;grub_printf (&quot;\<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&quot;);
<br>&gt; +&nbsp;&nbsp;grub_gotoxy (0, GRUB_TERM_HEIGHT - 3);<br>&gt; +&nbsp;&nbsp;cmdline_ret = grub_cmdline_get(&quot;&nbsp;&nbsp; Password : &quot;,<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; entered,<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; GRUB_PASSWORD_MAX_LENGTH,
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &#39;*&#39;,<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0);<br>&gt; +&nbsp;&nbsp;if (cmdline_ret == 0)<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;goto failed;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; /* User taped ESC */<br>&gt; +<br>&gt; +&nbsp;&nbsp;if (grub_password_check_password(entered, 0) == 0)
<br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;goto success;<br>&gt; +<br>&gt; + failed:<br>&gt; +&nbsp;&nbsp;return -1;<br>&gt; +<br>&gt; + success:<br>&gt; +&nbsp;&nbsp;return 0;<br>&gt; +<br>&gt; +}<br><br>Perhaps this belongs in password.c?<br><br>--<br>Marco<br><br><br>
<br>_______________________________________________<br>Grub-devel mailing list<br><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel
</a><br></blockquote></div><br><br clear="all"><br>-- <br>Julien RANC<br><a href="mailto:julien.ranc@gmail.com">julien.ranc@gmail.com</a>

------=_Part_136614_3897046.1186489036758--


