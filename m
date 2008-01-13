Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JE8LR-000174-0t
	for mharc-grub-devel@gnu.org; Sun, 13 Jan 2008 14:18:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JE8LO-00016z-Lr
	for grub-devel@gnu.org; Sun, 13 Jan 2008 14:18:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JE8LN-00016n-2b
	for grub-devel@gnu.org; Sun, 13 Jan 2008 14:18:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JE8LM-00016k-Vb
	for grub-devel@gnu.org; Sun, 13 Jan 2008 14:18:05 -0500
Received: from an-out-0708.google.com ([209.85.132.240])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JE8LM-0007tW-Kq
	for grub-devel@gnu.org; Sun, 13 Jan 2008 14:18:04 -0500
Received: by an-out-0708.google.com with SMTP id c25so350510ana.84
	for <grub-devel@gnu.org>; Sun, 13 Jan 2008 11:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=mPaxR9zctZUkicm8m2qEya8iBiNqEDYlitctW4oZ9ss=;
	b=dGGwSxD7GB99ojkmQEo3n4Saj91ALstTTpmSJnee+I3xXJarfDqKFKaT9L4yHHAAY5GThNy5Oi1nzN3abQNA7x5HdYR/FrMc9iuTEty4j6+/T+kR/k8OOkCMtrOoP8ZRZafLrcDPDXItSSGgPtF0gt/m67UKHTovq+4M4NpojUE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=MK+iDISXIaJ/oQhta7GyP8yq4B6mG86/2gbzmRXx/uwc7/w8ILpfpge2U6n1ZFENJcdyWSA9ouX/xWxgt7VY4onJy5ghlJiKYT4B2rI4/sDqkvHeB9qZ8GK6HWme8fjfMqFixB5fjM3kVgStFfTItjkhSJuXRwDkvr1WwUN5WB8=
Received: by 10.100.249.9 with SMTP id w9mr12123427anh.105.1200251883845;
	Sun, 13 Jan 2008 11:18:03 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Sun, 13 Jan 2008 11:18:03 -0800 (PST)
Message-ID: <ca0f59980801131118p636fa8d1t4c24a32972957d7c@mail.gmail.com>
Date: Mon, 14 Jan 2008 03:18:03 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87ir1xftyi.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980712310751h3e5af8cet9a729310b008cf0b@mail.gmail.com>
	<87ir1xftyi.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Bug fix for parser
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
X-List-Received-Date: Sun, 13 Jan 2008 19:18:07 -0000

On Jan 14, 2008 2:42 AM, Marco Gerards <mgerards@xs4all.nl> wrote:
> > @@ -99,6 +101,9 @@ grub_script_execute_cmdline (struct grub_script_cmd *cmd)
> >    grubcmd = grub_command_find (cmdline->cmdname);
> >    if (! grubcmd)
> >      {
> > +      /* Ignore errors.  */
> > +      grub_errno = GRUB_ERR_NONE;
> > +
>
> What are the implications of this?

here is the function :
  /* Lookup the command.  */
  grubcmd = grub_command_find (cmdline->cmdname);
  if (! grubcmd)
    {
      /* Ignore errors.  */
+     grub_errno = GRUB_ERR_NONE;

      /* It's not a GRUB command, try all functions.  */
      func = grub_script_function_find (cmdline->cmdname);
      if (! func)
	{

if the command is not found, grub_errno would be set, this will effect
the later grub_script_function_find when it try to load the module
from disk.


> >        /* It's not a GRUB command, try all functions.  */
> >        func = grub_script_function_find (cmdline->cmdname);
> >        if (! func)
> > diff --git a/normal/main.c b/normal/main.c
> > index ccea447..32e649c 100644
> > --- a/normal/main.c
> > +++ b/normal/main.c
> > @@ -261,6 +261,9 @@ read_config_file (const char *config, int nested)
> >        /* Execute the command(s).  */
> >        grub_script_execute (parsed_script);
> >
> > +      /* Ignore errors.  */
> > +      grub_errno = GRUB_ERR_NONE;
>
> Same for this.  Errors are not shown this way, for example.

if grub_error is set, it will effect the parser, caused menu not to be
showed, etc.

>
> >        /* The parsed script was executed, throw it away.  */
> >        grub_script_free (parsed_script);
> >      }
> > diff --git a/normal/parser.y b/normal/parser.y
> > index 19cd1bd..8771773 100644
> > --- a/normal/parser.y
> > +++ b/normal/parser.y
> > @@ -43,7 +43,7 @@
> >  %token GRUB_PARSER_TOKEN_FI          "fi"
> >  %token GRUB_PARSER_TOKEN_NAME
> >  %token GRUB_PARSER_TOKEN_VAR
> > -%type <cmd> script grubcmd command commands commandblock menuentry if
> > +%type <cmd> script script_1 grubcmd command commands commandblock menuentry if
> >  %type <arglist> arguments;
> >  %type <arg> argument;
> >  %type <string> "if" "while" "function" "else" "then" "fi"
> > @@ -55,12 +55,22 @@
> >
> >  %%
> >  /* It should be possible to do this in a clean way...  */
> > -script:              { state->err = 0} newlines commands
> > +script:              { state->err = 0} script_1
> >                 {
> > -                 state->parsed = $3;
> > +                 state->parsed = $2;
> >                 }
> >  ;
> >
> > +script_1:    commands { $$ = $1; }
> > +             | function '\n' { $$ = 0; }
> > +             | menuentry '\n' { $$ = $1; }
> > +;
>
> I do not like the name "script_1".

what do you suggest ?

>
> Looks fine to me at first sight.
>
> >  /* A function.  Carefully save the memory that is allocated.  Don't
> > @@ -194,7 +194,6 @@ function: "function" GRUB_PARSER_TOKEN_NAME
> >  commandblock:        '{'
> >                 {
> >                   grub_script_lexer_ref (state->lexerstate);
> > -                    grub_script_lexer_record_start (state->lexerstate);
>
> Ehm?  Can you explain this?  If I am not mistaken, this will result in
> a memory leak.

I split commandblock from menuentry, now it's a standalone statement.

commandblock:	'{'
		  {
		    grub_script_lexer_ref (state->lexerstate);
		  }
                newlines commands '}'
                  {
		    grub_script_lexer_deref (state->lexerstate);
		    $$ = $4;
		  }


>
> >                 }
> >                  newlines commands '}'
> >                    {
> > @@ -204,10 +203,17 @@ commandblock:   '{'
> >  ;
> >
> >  /* A menu entry.  Carefully save the memory that is allocated.  */
> > -menuentry:   "menuentry" argument newlines commandblock
> > +menuentry:   "menuentry" argument
> > +               {
> > +                 grub_script_lexer_ref (state->lexerstate);
> > +               } newlines '{'
> > +               {
> > +                 grub_script_lexer_record_start (state->lexerstate);
> > +               } newlines commands '}'
>
>
> What was the problem here?

I don't like the idea of deref in another statement, and now we can
use {} separately.

-- 
Bean


